#!/usr/bin/env python3
"""Instruction audit of a (decompressed) macOS kernelcache: what does a Cortex-A72 (ARMv8.0) lack?

Reads only code sections (S_ATTR_PURE_INSTRUCTIONS) from the fileset Mach-O, counts instruction
classes with exact bit masks (numpy), then cross-checks with capstone. Writes a markdown report.
Nothing from the kernelcache is copied into the report except counts and mnemonics.
"""
import struct, sys, collections
import numpy as np

path, out = sys.argv[1], sys.argv[2]
data = open(path, 'rb').read()
MH64 = 0xfeedfacf
LC_SEGMENT_64, LC_FILESET_ENTRY = 0x19, 0x80000035

def parse(off, name, acc, depth=0):
    magic, cpu, sub, ftype, ncmds, size, flags, _ = struct.unpack_from('<IiiIIIII', data, off)
    if magic != MH64:
        return
    p = off + 32
    for _ in range(ncmds):
        cmd, csz = struct.unpack_from('<II', data, p)
        if cmd == LC_SEGMENT_64:
            segname = data[p + 8:p + 24].split(b'\0')[0].decode()
            nsects = struct.unpack_from('<I', data, p + 64)[0]
            q = p + 72
            for _ in range(nsects):
                sname = data[q:q + 16].split(b'\0')[0].decode()
                addr, sz, foff = struct.unpack_from('<QQI', data, q + 32)
                fl = struct.unpack_from('<I', data, q + 64)[0]
                if fl & 0x80000000 and foff and sz:  # pure instructions
                    acc.append((name, segname + ',' + sname, foff, sz))
                q += 80
        elif cmd == LC_FILESET_ENTRY and depth == 0:
            vmaddr, fileoff, entry_off = struct.unpack_from('<QQI', data, p + 8)
            nm = data[p + entry_off:p + csz].split(b'\0')[0].decode()
            parse(fileoff, nm, acc, 1)
        p += csz

regions = []
parse(0, 'kernel', regions)
print('code regions:', len(regions), 'bytes:', sum(r[3] for r in regions))

# ---- bit-mask classes (mask, value) ----
def m(mask, val): return (mask, val)
def sysenc(op0, op1, crn, crm, op2, load): return 0xd5000000 | (load << 21) | ((op0 - 2) << 19) | (op1 << 16) | (crn << 12) | (crm << 8) | (op2 << 5)
def sysreg_pats(*regs):
    out = []
    for r in regs:
        out += [m(0xffffffe0, sysenc(*r, 0)), m(0xffffffe0, sysenc(*r, 1))]
    return out
HINTS = (0xd503233f, 0xd503237f, 0xd50323bf, 0xd50323ff, 0xd503211f, 0xd503215f, 0xd503219f, 0xd50321df, 0xd503231f, 0xd503235f, 0xd503239f, 0xd50323df, 0xd50320ff)
# name -> (patterns, what happens on a Cortex-A72 / how Malum or we handle it)
CLASSES = {
 'LSE LD<op>/SWP (v8.1)':        ([m(0x3f200c00, 0x38200000)], 'UNDEF. Not in Malum (A76 has it). Needs LL/SC stub or hv trap'),
 'LSE CAS/CASB/CASH (v8.1)':     ([m(0x3fa07c00, 0x08a07c00)], 'UNDEF. Same'),
 'LSE CASP (v8.1)':              ([m(0xbfa07c00, 0x08207c00)], 'UNDEF. Same'),
 'RCpc LDAPR/B/H (v8.3)':        ([m(0x3ffffc00, 0x38bfc000)], 'UNDEF. 1:1 rewrite to LDAR (v8.0), stronger ordering, same size'),
 'RCpc-imm LDAPUR/STLUR (v8.4)': ([m(0x3f200c00, 0x19000000)], 'UNDEF. offset != 0 so not 1:1; stub'),
 'PAC PAC*/AUT*/XPAC* non-hint': ([m(0xffffe000, 0xdac10000)], 'UNDEF. Malum 1:1 -> NOP'),
 'PAC RETAA/RETAB/ERETAA/B':     ([m(0xffffffff, v) for v in (0xd65f0bff, 0xd65f0fff, 0xd69f0bff, 0xd69f0fff)], 'UNDEF. Malum 1:1 -> RET/ERET'),
 'PAC BRAA*/BLRAA*':             ([m(0xfefff800, 0xd61f0800)], 'UNDEF. Malum 1:1 -> BR/BLR'),
 'PAC LDRAA/LDRAB':              ([m(0xff200400, 0xf8200400)], 'UNDEF. 1:1 -> LDR/LDUR when offset fits, else stub'),
 'PACGA':                        ([m(0xffe0fc00, 0x9ac03000)], 'UNDEF. Malum -> MOV Xd,XZR'),
 'PAC hint-space (NOP)':         ([m(0xffffffff, v) for v in HINTS], 'NOP on A72, nothing to do'),
 'BTI hint (NOP)':               ([m(0xffffff3f, 0xd503241f)], 'NOP on A72, nothing to do'),
 'AES AESE/AESD/AESMC/AESIMC':   ([m(0xfffffc00, v) for v in (0x4e284800, 0x4e285800, 0x4e286800, 0x4e287800)], 'UNDEF: Pi 400 has NO crypto ext (A76 has). Needs software AES'),
 'SHA1/SHA256':                  ([m(0xffe0fc00, v) for v in (0x5e000000, 0x5e001000, 0x5e002000, 0x5e003000, 0x5e004000, 0x5e005000, 0x5e006000)] + [m(0xfffffc00, v) for v in (0x5e280800, 0x5e281800, 0x5e282800)], 'UNDEF: no crypto ext. Needs software SHA'),
 'PMULL/PMULL2 (64-bit poly)':   ([m(0xffe0fc00, 0x0ee0e000), m(0xffe0fc00, 0x4ee0e000)], 'UNDEF: no crypto ext. Software carry-less multiply'),
 'SHA3/SHA512/SM3/SM4 (0xCE..)': ([m(0xff000000, 0xce000000)], 'UNDEF on A72 and A76'),
 'RDM SQRDMLAH/SQRDMLSH (v8.1)': ([m(0xbf20fc00, 0x2e008400), m(0xbf00f400, 0x2f00d000), m(0xff20fc00, 0x7e008400)], 'UNDEF on A72. Stub/emulate'),
 'DotProd SDOT/UDOT (v8.2)':     ([m(0xbf20fc00, 0x0e009400), m(0xbf00f400, 0x2f00e000), m(0xbf00f400, 0x0f00e000)], 'UNDEF on A72. Stub/emulate'),
 'FCMA FCMLA/FCADD (v8.3)':      ([m(0xbf209c00, 0x2e008c00), m(0xbf009400, 0x2f001000), m(0xbf20fc00, 0x2e00e400)], 'UNDEF on A72 and A76. Malum emulates at EL1'),
 'FJCVTZS (v8.3)':               ([m(0xfffffc00, 0x1e7e0000)], 'UNDEF on A72 and A76'),
 'FlagM CFINV/SETF/RMIF (v8.4)': ([m(0xffffffff, 0xd500401f), m(0xfffffc1f, 0x3a00080d), m(0xfffffc1f, 0x3a00480d), m(0xffe00c10, 0xba000400)], 'UNDEF on A72 and A76'),
 'SB barrier (v8.5)':            ([m(0xffffffff, 0xd50330ff)], 'UNDEF. Malum -> ISB'),
 'MSR PAN/UAO #imm (v8.1/8.2)':  ([m(0xfffff0ff, 0xd500409f), m(0xfffff0ff, 0xd500407f)], 'UNDEF on A72 (A76 has). 1:1 -> NOP, loses PAN protection only'),
 'MSR/MRS PAN,UAO regs':         (sysreg_pats((3, 0, 4, 2, 3), (3, 0, 4, 2, 4)), 'UNDEF on A72. NOP / MOV Xt,XZR'),
 'MSR/MRS DIT,SSBS,TCO':         (sysreg_pats((3, 3, 4, 2, 5), (3, 3, 4, 2, 6), (3, 3, 4, 2, 7)) + [m(0xfffff0ff, v) for v in (0xd503403f, 0xd503405f, 0xd503409f)], 'UNDEF on A72. Malum rewrites'),
 'DC CVAP/CVADP (v8.2)':         ([m(0xffffffe0, 0xd50b7c20), m(0xffffffe0, 0xd50b7d20)], 'UNDEF on A72. 1:1 -> DC CVAC'),
 'Apple GXF genter/gexit':       ([m(0xffffffff, 0x00201420), m(0xffffffff, 0x00201400)], 'Apple only: Malum shim'),
 'Apple AMX (0x0020xxxx)':       ([m(0xfffff000, 0x00201000)], 'Apple only: hidden via sysctl'),
}
words = []
for name, sec, off, sz in regions:
    n = sz // 4
    words.append(np.frombuffer(data, dtype='<u4', count=n, offset=off))
allw = np.concatenate(words)
total = len(allw)
rows = []
for cname, (pats, why) in CLASSES.items():
    if not pats: continue
    hit = np.zeros(total, dtype=bool)
    for mask, val in pats:
        hit |= (allw & np.uint32(mask)) == np.uint32(val)
    rows.append((cname, int(hit.sum()), why))
# system register access: MRS 0xd53xxxxx (L=1), MSR 0xd51xxxxx; op0 bits 20:19 -> op0=2+bit19 ; fields op1 18:16 crn 15:12 crm 11:8 op2 7:5
sysreg = ((allw & 0xffd00000) == 0xd5100000)
op0 = 2 + ((allw >> 19) & 1)
crn = (allw >> 12) & 15
impdef = sysreg & (op0 == 3) & ((crn == 11) | (crn == 15))
rows.append(('MRS/MSR IMPDEF regs (op0=3, CRn=11/15)', int(impdef.sum()), 'Apple only: Malum EL1 shim'))
sysreg_all = int(sysreg.sum())

# per-kext breakdown for the three headline classes
def per_region(pats):
    pats = pats[0]
    res = collections.Counter(); i = 0
    for (name, sec, off, sz), w in zip(regions, words):
        h = np.zeros(len(w), dtype=bool)
        for mask, val in pats:
            h |= (w & np.uint32(mask)) == np.uint32(val)
        res[name] += int(h.sum())
    return res.most_common(12)

lines = ['# macOS kernelcache instruction audit for Cortex-A72 (ARMv8.0)', '',
         f'File: `{path}`  ', f'Code regions: {len(regions)}, instructions scanned: {total:,}', '',
         '| class | words | on a Cortex-A72 |', '|---|---:|---|']
for n, c, why in rows: lines.append(f'| {n} | {c:,} | {why} |')
lines += ['', f'(all MSR/MRS-sysreg words: {sysreg_all:,}; hits include some data-in-text, so treat as upper bounds)', '']
for title in ('LSE LD<op>/SWP (v8.1)', 'LSE CAS/CASB/CASH (v8.1)', 'RCpc LDAPR/B/H (v8.3)', 'AES AESE/AESD/AESMC/AESIMC', 'SHA1/SHA256'):
    lines += [f'## Where: {title}', '']
    for nm, c in per_region(CLASSES[title]):
        if c: lines.append(f'- `{nm}`: {c:,}')
    lines.append('')

# sysreg histogram
ids = collections.Counter()
for v in allw[impdef][:2000000]:
    v = int(v); l = (v >> 21) & 1
    ids[('mrs' if l else 'msr', 3, (v >> 16) & 7, (v >> 12) & 15, (v >> 8) & 15, (v >> 5) & 7)] += 1
lines += ['## Top IMPDEF system registers (Apple custom)', '']
for k, c in ids.most_common(40):
    lines.append(f'- {k[0]} S{k[1]}_{k[2]}_C{k[3]}_C{k[4]}_{k[5]}: {c:,}')
lines.append('')

# capstone cross-check
try:
    import capstone
    md = capstone.Cs(capstone.CS_ARCH_ARM64, capstone.CS_MODE_LITTLE_ENDIAN)
    md.detail = True
    md.skipdata = True
    groups = collections.Counter(); undec = 0; mn = collections.defaultdict(collections.Counter)
    n = 0
    LIMIT = 40_000_000
    for (name, sec, off, sz), w in zip(regions, words):
        buf = data[off:off + sz - sz % 4]
        for ins in md.disasm(buf, 0):
            n += 1
            if ins.mnemonic == '.byte' or ins.mnemonic == '.word':
                undec += 1; continue
            for g in ins.groups:
                gn = md.group_name(g)
                if gn and gn not in ('jump', 'call', 'ret', 'int', 'privilege', 'branch_relative', 'brk', 'iret'):
                    groups[gn] += 1
                    if len(mn[gn]) < 400: mn[gn][ins.mnemonic] += 1
            if n >= LIMIT: break
        if n >= LIMIT: break
    lines += ['## capstone cross-check (instruction groups)', '', f'decoded: {n:,}; undecodable words: {undec:,}', '']
    for gn, c in groups.most_common():
        lines.append(f'- {gn}: {c:,}  (top: ' + ', '.join(f'{a} {b}' for a, b in mn[gn].most_common(6)) + ')')
except Exception as e:
    lines += ['## capstone cross-check skipped', '', repr(e)]

open(out, 'w').write('\n'.join(lines) + '\n')
print('\n'.join(lines))

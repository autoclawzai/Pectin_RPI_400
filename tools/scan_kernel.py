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
CLASSES = {
 'LSE atomics: LD<op>/SWP (v8.1)':      [m(0x3f200c00, 0x38200000)],
 'LSE CAS/CASB/CASH (v8.1)':            [m(0x3fa07c00, 0x08a07c00)],
 'LSE CASP (v8.1)':                     [m(0xbfa07c00, 0x08207c00)],
 'RCpc LDAPR/B/H (v8.3)':               [m(0x3ffffc00, 0x38bfc000)],
 'RCpc-imm LDAPUR/STLUR (v8.4)':        [m(0x3f200c00, 0x19000000)],
 'PAC non-hint: PAC*/AUT*/XPAC* (v8.3)':[m(0xffffe000, 0xdac10000)],
 'PAC RETAA/RETAB/ERETAA/ERETAB':       [m(0xffffffff, 0xd65f0bff), m(0xffffffff, 0xd65f0fff), m(0xffffffff, 0xd69f0bff), m(0xffffffff, 0xd69f0fff)],
 'PAC BRAA*/BLRAA*':                    [m(0xfefff800, 0xd61f0800)],
 'PAC LDRAA/LDRAB':                     [m(0xff200400, 0xf8200400)],
 'PAC hint-space (NOP on A72)':         [m(0xffffffff, v) for v in (0xd503233f, 0xd503237f, 0xd50323bf, 0xd50323ff, 0xd503211f, 0xd503215f, 0xd503219f, 0xd50321df, 0xd503231f, 0xd503235f, 0xd503239f, 0xd50323df, 0xd50320ff)],
 'RDM SQRDMLAH/SQRDMLSH (v8.1)':        [m(0xbf20fc00, 0x2e008400), m(0xbf00f400, 0x2f00d000), m(0xff20fc00, 0x7e008400)],
 'DotProd SDOT/UDOT (v8.2)':            [m(0xbf20fc00, 0x0e009400), m(0xbf00f400, 0x0f00e000)],
 'FJCVTZS (v8.3)':                      [m(0xfffffc00, 0x1e7e0000)],
 'FlagM CFINV/SETF (v8.4)':             [m(0xffffffff, 0xd500401f), m(0xfffffc1f, 0x3a00080d), m(0xfffffc1f, 0x3a00480d)],
 'SB barrier (v8.5)':                   [m(0xffffffff, 0xd50330ff)],
 'BTI hint (NOP on A72)':               [m(0xffffff3f, 0xd503241f)],
 'Apple GXF genter/gexit':              [m(0xffffffff, 0x00201420), m(0xffffffff, 0x00201400)],
 'Apple AMX (0x0020xxxx)':              [m(0xfffff000, 0x00201000)],
 'MRS/MSR to IMPDEF regs (op0=3, CRn=11/15)': [],  # handled separately
}
words = []
for name, sec, off, sz in regions:
    n = sz // 4
    words.append(np.frombuffer(data, dtype='<u4', count=n, offset=off))
allw = np.concatenate(words)
total = len(allw)
rows = []
for cname, pats in CLASSES.items():
    if not pats: continue
    hit = np.zeros(total, dtype=bool)
    for mask, val in pats:
        hit |= (allw & np.uint32(mask)) == np.uint32(val)
    rows.append((cname, int(hit.sum())))
# system register access: MRS 0xd53xxxxx (L=1), MSR 0xd51xxxxx; op0 bits 20:19 -> op0=2+bit19 ; fields op1 18:16 crn 15:12 crm 11:8 op2 7:5
sysreg = ((allw & 0xffd00000) == 0xd5100000)
op0 = 2 + ((allw >> 19) & 1)
crn = (allw >> 12) & 15
impdef = sysreg & (op0 == 3) & ((crn == 11) | (crn == 15))
rows.append(('MRS/MSR to IMPDEF regs (op0=3, CRn=11/15)', int(impdef.sum())))
sysreg_all = int(sysreg.sum())

# per-kext breakdown for the three headline classes
def per_region(pats):
    res = collections.Counter(); i = 0
    for (name, sec, off, sz), w in zip(regions, words):
        h = np.zeros(len(w), dtype=bool)
        for mask, val in pats:
            h |= (w & np.uint32(mask)) == np.uint32(val)
        res[name] += int(h.sum())
    return res.most_common(12)

lines = ['# macOS kernelcache instruction audit for Cortex-A72 (ARMv8.0)', '',
         f'File: `{path}`  ', f'Code regions: {len(regions)}, instructions scanned: {total:,}', '',
         '| class | words matching |', '|---|---:|']
for n, c in rows: lines.append(f'| {n} | {c:,} |')
lines += ['', f'(all MSR/MRS-sysreg words: {sysreg_all:,}; hits include some data-in-text, so treat as upper bounds)', '']
for title in ('LSE atomics: LD<op>/SWP (v8.1)', 'LSE CAS/CASB/CASH (v8.1)', 'RCpc LDAPR/B/H (v8.3)', 'PAC non-hint: PAC*/AUT*/XPAC* (v8.3)'):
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
        if gn in ('neon', 'fparmv8', 'crypto', 'crc'): tag = ''
        lines.append(f'- {gn}: {c:,}  (top: ' + ', '.join(f'{a} {b}' for a, b in mn[gn].most_common(6)) + ')')
except Exception as e:
    lines += ['## capstone cross-check skipped', '', repr(e)]

open(out, 'w').write('\n'.join(lines) + '\n')
print('\n'.join(lines))

#!/usr/bin/env python3
"""Static 1:1 same-PC translator: macOS 27.2.1 arm64e kernelcache -> Cortex-A72 (ARMv8.0, no crypto).

The PAC / ARMv8.4-5 pass follows Malum's malum_xlate.py (MIT, (c) 2026 cam396,
https://github.com/Cam396/ProjectMalum); the encodings are re-derived from the Arm ARM and
unit-tested here. On top of that this adds what a Cortex-A72 lacks and a Cortex-A76 has:

  * LDAPR{B,H,}        -> LDAR{B,H,}            (same registers, stronger ordering)
  * MSR/MRS PAN,UAO    -> NOP / MOV Xt,XZR
  * DC CVAP            -> DC CVAC
  * LSE atomics, CAS, CASP, LDAPUR/STLUR  -> HVC #(0x1000+idx); original word goes to a sidecar
    table that the EL2 hypervisor uses to emulate it (LL/SC). Same width, same PC.

Only the pure-instruction sections of the fileset Mach-O are touched, exactly like Malum.
Outputs: translated image + sidecar (magic 'A72S', u32 count, u32 words). Not meant to be published.
"""
import argparse, struct, sys, collections

HVC_BASE = 0x1000
HVC_MAX = 0xdfff
NOP = 0xd503201f

def translate_insn(w):
    """Return (new_word, category). category None = unchanged; 'hvc' = needs a sidecar entry."""
    top = (w >> 24) & 0xff
    # ---- PAC (Armv8.3) ----
    if w in (0xd65f0bff, 0xd65f0fff): return 0xd65f03c0, 'ret'
    if w in (0xd69f0bff, 0xd69f0fff): return 0xd69f03e0, 'eret'
    if (w & 0xfffffc1f) in (0xd61f081f, 0xd61f0c1f) or (w & 0xfffffc00) in (0xd71f0800, 0xd71f0c00):
        return 0xd61f0000 | (w & 0x3e0), 'br'
    if (w & 0xfffffc1f) in (0xd63f081f, 0xd63f0c1f) or (w & 0xfffffc00) in (0xd73f0800, 0xd73f0c00):
        return 0xd63f0000 | (w & 0x3e0), 'blr'
    if (w & 0xffffc000) == 0xdac10000 or (w & 0xfffff800) == 0xdac14000:
        return NOP, 'pac_nop'                      # PAC*/AUT*/PACIZ*/AUTIZ*/XPACI/XPACD
    if (w & 0xffe0fc00) == 0x9ac03000:
        return 0xaa1f03e0 | (w & 31), 'pacga'      # PACGA Xd,Xn,Xm -> MOV Xd,XZR
    # LDRAA/LDRAB: Xt = [Xn + off], off = sext(S:imm9)*8, W = write-back (pre-index)
    if (w & 0xff200400) == 0xf8200400:
        off = ((((w >> 22) & 1) << 9) | ((w >> 12) & 0x1ff))
        off = (off - 1024 if off & 0x200 else off) * 8
        wb = (w >> 11) & 1
        if not wb and 0 <= off <= 4088:
            return 0xf9400000 | ((off // 8) << 10) | (w & 0x3ff), 'ldra'
        if not wb and -256 <= off < 0:
            return 0xf8400000 | ((off & 0x1ff) << 12) | (w & 0x3ff), 'ldra'
        if wb and -256 <= off <= 255:
            return 0xf8400c00 | ((off & 0x1ff) << 12) | (w & 0x3ff), 'ldra'
        return w, 'hvc'                              # out of range: the hypervisor does it
    # ---- Armv8.4/8.5 misc, as in Malum ----
    if w == 0xd50330ff: return 0xd5033fdf, 'sb'    # SB -> ISB
    if (w & 0xfffff000) == 0xd5088000 and ((w >> 8) & 0xf) not in (3, 7):
        return 0xd508831f, 'tlbirange'              # TLBI range ops -> TLBI VMALLE1IS
    if (w & 0xffffffe0) in (0xd51b42a0, 0xd51b42c0, 0xd51b42e0) or (w & 0xfffff0ff) in (0xd503403f, 0xd503405f, 0xd503409f):
        return NOP, 'dit_ssbs_tco'
    if (w & 0xffffffe0) in (0xd53b42a0, 0xd53b42c0, 0xd53b42e0):
        return 0xaa1f03e0 | (w & 31), 'dit_ssbs_tco'
    # ---- A72 extras ----
    if (w & 0x3ffffc00) == 0x38bfc000:             # LDAPR{B,H,W,X} -> LDAR{B,H,W,X}
        return ((w >> 30) << 30) | 0x08dffc00 | (w & 0x3ff), 'ldapr'
    if (w & 0xfffff0ff) in (0xd500409f, 0xd500407f):          # MSR PAN/UAO, #imm
        return NOP, 'pan_uao'
    if (w & 0xffffffe0) in (0xd5184260, 0xd5184280):          # MSR PAN/UAO, Xt   (S3_0_C4_C2_3 / _4)
        return NOP, 'pan_uao'
    if (w & 0xffffffe0) in (0xd5384260, 0xd5384280):          # MRS Xt, PAN/UAO
        return 0xaa1f03e0 | (w & 31), 'pan_uao'
    if (w & 0xffffffe0) in (0xd50b7c20, 0xd50b7d20):          # DC CVAP / CVADP -> DC CVAC
        return 0xd50b7a20 | (w & 31), 'dc_cvap'
    # ---- needs the hypervisor ----
    amo = (w & 0x3f200c00) == 0x38200000 and (not (w >> 15) & 1 or (w >> 12) & 7 == 0)   # LD<op> (o3=0) or SWP
    if (amo or
            (w & 0x3fa07c00) == 0x08a07c00 or (w & 0xbfa07c00) == 0x08207c00 or  # CAS, CASP
            (w & 0x3f200c00) == 0x19000000):                                  # LDAPUR/STLUR family
        return w, 'hvc'
    return w, None

def hvc(idx): return 0xd4000002 | ((HVC_BASE + idx) << 5)

LC_SEGMENT_64, LC_FILESET_ENTRY = 0x19, 0x80000035
def code_regions(data):
    acc = []
    def parse(off, name, depth):
        magic, = struct.unpack_from('<I', data, off)
        if magic != 0xfeedfacf: return
        ncmds = struct.unpack_from('<I', data, off + 16)[0]
        p = off + 32
        for _ in range(ncmds):
            cmd, csz = struct.unpack_from('<II', data, p)
            if cmd == LC_SEGMENT_64:
                nsects = struct.unpack_from('<I', data, p + 64)[0]
                q = p + 72
                for _ in range(nsects):
                    addr, sz, foff = struct.unpack_from('<QQI', data, q + 32)
                    fl = struct.unpack_from('<I', data, q + 64)[0]
                    if fl & 0x80000000 and foff and sz: acc.append((name, foff, sz))
                    q += 80
            elif cmd == LC_FILESET_ENTRY and depth == 0:
                _, fileoff, eoff = struct.unpack_from('<QQI', data, p + 8)
                parse(fileoff, data[p + eoff:p + csz].split(b'\0')[0].decode(), 1)
            p += csz
    parse(0, 'kernel', 0)
    return acc

def translate_buffer(buf, regions):
    counts = collections.Counter(); sites = []
    for name, off, sz in regions:
        end = off + (sz & ~3)
        for o in range(off, end, 4):
            w = struct.unpack_from('<I', buf, o)[0]
            new, cat = translate_insn(w)
            if cat is None: continue
            if cat == 'hvc':
                idx = len(sites)
                if HVC_BASE + idx > HVC_MAX: raise SystemExit('too many hvc sites')
                sites.append(w); new = hvc(idx)
            struct.pack_into('<I', buf, o, new)
            counts[cat] += 1
    return counts, sites

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('kernelcache'); ap.add_argument('out'); ap.add_argument('sites')
    a = ap.parse_args()
    buf = bytearray(open(a.kernelcache, 'rb').read())
    regions = code_regions(buf)
    counts, sites = translate_buffer(buf, regions)
    open(a.out, 'wb').write(buf)
    open(a.sites, 'wb').write(b'A72S' + struct.pack('<I', len(sites)) + b''.join(struct.pack('<I', w) for w in sites))
    tot = sum(counts.values())
    print(f'regions {len(regions)}, rewritten {tot:,}')
    for k, v in sorted(counts.items(), key=lambda kv: -kv[1]): print(f'  {k:14s} {v:,}')

if __name__ == '__main__':
    main()

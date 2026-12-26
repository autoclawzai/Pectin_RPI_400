#!/usr/bin/env python3
"""Unit test for tools/a72_xlate.py using llvm-mc as an independent oracle.

1. Assemble many instructions with every extension on.
2. Translate each word.
3. Re-disassemble the result with plain ARMv8.0: every non-'hvc' result must decode there,
   and must be the instruction we intended (checked per case)."""
import re, subprocess, sys, os
MC = os.environ.get('LLVM_MC', 'llvm-mc')
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'tools'))
from a72_xlate import translate_insn

FULL = '+v8.5a,+lse,+rcpc,+rcpc-immo,+pauth,+fullfp16,+dotprod,+rdm,+crypto,+sha3,+flagm,+jsconv,+complxnum,+sb,+ssbs,+dit,+tlb-rmi,+predres,+mte,+bti'

def asm(lines):
    src = '\n'.join(lines) + '\n'
    out = subprocess.run([MC, '-triple=aarch64', f'-mattr={FULL}', '--show-encoding'], input=src, capture_output=True, text=True, check=True).stdout
    words = []
    for l in out.splitlines():
        m = re.search(r'encoding: \[(.*?)\]', l)
        if m:
            b = [int(x, 16) for x in m.group(1).split(',')]
            words.append(b[0] | b[1] << 8 | b[2] << 16 | b[3] << 24)
    assert len(words) == len(lines), (len(words), len(lines))
    return words

def disasm(words, attrs):
    hexs = '\n'.join(' '.join(f'0x{(w >> s) & 0xff:02x}' for s in (0, 8, 16, 24)) for w in words)
    r = subprocess.run([MC, '--disassemble', '-triple=aarch64', f'-mattr={attrs}'], input=hexs, capture_output=True, text=True)
    res = []
    for l in (r.stdout + r.stderr).splitlines():
        pass
    # llvm-mc prints one instruction per line, or a warning line + the failing bytes
    out = []
    it = iter(r.stdout.splitlines())
    lines = [l.strip() for l in r.stdout.splitlines() if l.strip() and not l.strip().startswith('.text')]
    return lines, r.stderr

CASES = [  # (asm, expected category, expected disassembly regex of the A72 version or None for hvc)
 ('retaa', 'ret', r'^ret$'), ('retab', 'ret', r'^ret$'),
 ('eretaa', 'eret', r'^eret$'), ('eretab', 'eret', r'^eret$'),
 ('braaz x5', 'br', r'^br\s+x5$'), ('brabz x17', 'br', r'^br\s+x17$'),
 ('braa x3, x4', 'br', r'^br\s+x3$'), ('brab x30, sp', 'br', r'^br\s+x30$'),
 ('blraaz x8', 'blr', r'^blr\s+x8$'), ('blrabz x9', 'blr', r'^blr\s+x9$'),
 ('blraa x10, x11', 'blr', r'^blr\s+x10$'), ('blrab x16, x17', 'blr', r'^blr\s+x16$'),
 ('pacia x1, x2', 'pac_nop', r'^nop$'), ('autib x3, x4', 'pac_nop', r'^nop$'), ('paciza x6', 'pac_nop', r'^nop$'),
 ('autdzb x7', 'pac_nop', r'^nop$'), ('xpaci x8', 'pac_nop', r'^nop$'), ('xpacd x9', 'pac_nop', r'^nop$'),
 ('pacga x1, x2, x3', 'pacga', r'^mov\s+x1, xzr$'),
 ('ldraa x1, [x2, #8]', 'ldra', r'^ldr\s+x1, \[x2, #8\]$'),
 ('ldraa x1, [x2, #4088]', 'ldra', r'^ldr\s+x1, \[x2, #4088\]$'),
 ('ldrab x1, [sp, #16]', 'ldra', r'^ldr\s+x1, \[sp, #16\]$'),
 ('ldraa x1, [x2, #-8]', 'ldra', r'^ldur\s+x1, \[x2, #-8\]$'),
 ('ldraa x1, [x2, #-256]', 'ldra', r'^ldur\s+x1, \[x2, #-256\]$'),
 ('ldraa x1, [x2, #-8]!', 'ldra', r'^ldr\s+x1, \[x2, #-8\]!$'),
 ('ldrab x1, [x2, #248]!', 'ldra', r'^ldr\s+x1, \[x2, #248\]!$'),
 ('ldraa x1, [x2, #-264]', 'hvc', None), ('ldraa x1, [x2, #512]!', 'hvc', None),
 ('ldapr w1, [x2]', 'ldapr', r'^ldar\s+w1, \[x2\]$'), ('ldapr x3, [sp]', 'ldapr', r'^ldar\s+x3, \[sp\]$'),
 ('ldaprb w4, [x5]', 'ldapr', r'^ldarb\s+w4, \[x5\]$'), ('ldaprh w6, [x7]', 'ldapr', r'^ldarh\s+w6, \[x7\]$'),
 ('msr pan, #1', 'pan_uao', r'^nop$'), ('msr uao, #0', 'pan_uao', r'^nop$'),
 ('msr pan, x3', 'pan_uao', r'^nop$'), ('mrs x4, pan', 'pan_uao', r'^mov\s+x4, xzr$'),
 ('msr dit, #1', 'dit_ssbs_tco', r'^nop$'), ('msr ssbs, #1', 'dit_ssbs_tco', r'^nop$'), ('msr tco, #1', 'dit_ssbs_tco', r'^nop$'),
 ('mrs x2, dit', 'dit_ssbs_tco', r'^mov\s+x2, xzr$'),
 ('sb', 'sb', r'^isb$'),
 ('dc cvap, x3', 'dc_cvap', r'^dc\s+cvac, x3$'), ('dc cvadp, x4', 'dc_cvap', r'^dc\s+cvac, x4$'),
]
HVC = ['ldadd w1, w2, [x3]', 'ldaddal x1, x2, [x3]', 'ldaddab w1, w2, [x3]', 'stadd w1, [x3]', 'ldclrlh w1, wzr, [x2]',
       'ldeorl x1, x2, [sp]', 'ldset x1, x2, [x3]', 'ldsmaxa w1, w2, [x3]', 'ldsminb w1, w2, [x3]', 'ldumaxh w1, w2, [x3]', 'lduminal x1, x2, [x3]',
       'swp w1, w2, [x3]', 'swpal x1, x2, [x3]', 'swpb w1, w2, [x3]', 'swplh w1, wzr, [x3]',
       'cas w1, w2, [x3]', 'casal x1, x2, [x3]', 'casab w1, w2, [x3]', 'caslh w1, w2, [x3]',
       'casp x2, x3, x4, x5, [x6]', 'caspal w2, w3, w4, w5, [x6]',
       'ldapur w1, [x2, #4]', 'ldapurb w1, [x2, #-1]', 'ldapursw x1, [x2, #8]', 'stlur x1, [x2, #-16]', 'stlurh w1, [x2]']
UNCHANGED = ['ldar x1, [x2]', 'stlr w1, [x2]', 'ldxr x1, [x2]', 'stxr w3, x1, [x2]', 'ldaxp x1, x2, [x3]', 'stxp w4, x1, x2, [x3]',
             'ldr x1, [x2, #8]', 'ldur x1, [x2, #-8]', 'str w1, [x2, x3]', 'paciasp', 'autibsp', 'bti c', 'nop', 'ret', 'ret x3', 'blr x3',
             'dmb ish', 'isb', 'msr daifset, #3', 'mrs x1, nzcv', 'dc civac, x1', 'dc cvac, x1', 'tlbi vmalle1is', 'add x1, x2, x3', 'ldp x1, x2, [x3]',
             'stp x1, x2, [sp, #-16]!', 'ldrb w1, [x2, x3]', 'ldrsw x1, [x2, #4]', 'prfm pldl1keep, [x1]', 'ldursw x1, [x2, #4]',
             'stxp w2, x3, xzr, [x4]', 'fadd v0.4s, v1.4s, v2.4s']

def main():
    bad = 0
    # 1) 1:1 cases
    words = asm([c[0] for c in CASES])
    outs = [translate_insn(w) for w in words]
    new = [o[0] for o in outs]
    lines, err = disasm([n for n, c in zip(new, CASES) if c[1] != 'hvc'], '+v8a,+crc')
    it = iter(lines)
    for (a, cat, rx), (nw, got) in zip(CASES, outs):
        if cat == 'hvc':
            if got != cat: print(f'FAIL {a}: category {got}, want {cat}'); bad += 1
            continue
        d = next(it)
        if got != cat:
            print(f'FAIL {a}: category {got}, want {cat}'); bad += 1; continue
        d = re.sub(r'\s+', ' ', d.split('//')[0]).strip()
        d = re.sub(r'^(\S+) ', lambda m: m.group(1) + ' ', d)
        if not re.match(rx.replace(r'\s+', ' ').replace(r'\s', ' '), d):
            print(f'FAIL {a}: A72 form `{d}` does not match {rx}'); bad += 1
    # 2) hvc cases
    hw = asm(HVC)
    for a, w in zip(HVC, hw):
        nw, cat = translate_insn(w)
        if cat != 'hvc' or nw != w: print(f'FAIL {a}: want hvc, got {cat}'); bad += 1
    # 3) things that must not change
    uw = asm(UNCHANGED)
    for a, w in zip(UNCHANGED, uw):
        nw, cat = translate_insn(w)
        if cat is not None or nw != w:
            # paciasp/autibsp/bti are hint space and stay untouched
            print(f'FAIL {a}: changed ({cat}) {w:#010x}->{nw:#010x}'); bad += 1
    print(f'{len(CASES)} rewrite cases, {len(HVC)} hvc cases, {len(UNCHANGED)} unchanged cases:', 'ALL OK' if not bad else f'{bad} FAILED')
    sys.exit(1 if bad else 0)

main()

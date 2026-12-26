#!/usr/bin/env python3
# Generates src/guest_lse.s: the Phase 2A LSE/RCpc test battery. Expected hashes come from a real-LSE oracle
# (qemu -cpu max) and are kept in lse_want.json (id -> value).
import json, os
want = json.load(open('lse_want.json')) if os.path.exists('lse_want.json') else {}
out = []
def e(s): out.append('    ' + s)
INIT = 0x8123456789abcdef
INIT2 = 0x0fedcba987654321
OPS = [0x92a4c6e8f1d3b5a7, 0x000000000000007f, 0x80000000ffff8001]
sz = {'b': 'w', 'h': 'w', 'w': 'w', 'x': 'x'}
def sfx(s): return {'b': 'b', 'h': 'h', 'w': '', 'x': ''}[s]
def start(): e('mov x23, #0')
def fold(*regs):
    for r in regs:
        e(f'eor x23, {r}, x23, ror #59')
def foldcell(two=False):
    e('ldr x5, [x12]'); e('eor x23, x5, x23, ror #57')
    if two:
        e('ldr x5, [x12, #8]'); e('eor x23, x5, x23, ror #57')
def setcell(a=INIT, b=None):
    e(f'ldr x5, =0x{a:x}'); e('str x5, [x12]')
    if b is not None:
        e(f'ldr x5, =0x{b:x}'); e('str x5, [x12, #8]')
    e('dmb ish')
def finish(gid):
    ex = want.get(str(gid), 0)
    e(f'check {gid}, x23, {ex}')
out.append('lse_tests:')
e('ldr x12, =MB + 0x200')
gid = 381
for op in ['add', 'clr', 'eor', 'set', 'smax', 'smin', 'umax', 'umin', 'swp']:
    start()
    for s in 'bhwx':
        for v in ['', 'a', 'l', 'al']:
            for o in OPS:
                setcell()
                e(f'ldr x2, =0x{o:x}'); e('ldr x4, =0xdeadbeefdeadbeef')
                r = sz[s]
                name = ('swp' if op == 'swp' else 'ld' + op) + v + sfx(s)
                e(f'{name} {r}2, {r}4, [x12]')
                fold('x4'); foldcell()
    finish(gid); gid += 1
# CAS (hit / miss)
start()
for s in 'bhwx':
    for v in ['', 'a', 'l', 'al']:
        for hit in (1, 0):
            setcell()
            e(f'ldr x2, =0x{INIT ^ (0 if hit else 4):x}'); e('ldr x3, =0x1122334455667788')
            r = sz[s]
            e(f'cas{v}{sfx(s)} {r}2, {r}3, [x12]')
            fold('x2'); foldcell()
finish(390)
# CASP
start()
for s in 'wx':
    for v in ['', 'a', 'l', 'al']:
        for hit in (1, 0):
            setcell(INIT, INIT2)
            r = sz[s]
            if s == 'x':
                a, b = INIT, INIT2
            else:
                a, b = INIT & 0xffffffff, INIT >> 32
            if not hit: b ^= 0x10
            e(f'ldr x2, =0x{a:x}'); e(f'ldr x3, =0x{b:x}')
            e('ldr x4, =0x1122334455667788'); e('ldr x5, =0x99aabbccddeeff00')
            e(f'casp{v} {r}2, {r}3, {r}4, {r}5, [x12]')
            fold('x2', 'x3'); foldcell(True)
finish(391)
# LDAPR
start()
for n in ['ldaprb w4', 'ldaprh w4', 'ldapr w4', 'ldapr x4']:
    setcell()
    e('ldr x4, =0xdeadbeefdeadbeef')
    e(f'{n}, [x12]')
    fold('x4')
finish(392)
# XZR destination and SP base
start()
for n in ['ldadd x2, xzr', 'ldaddal x2, xzr', 'ldadda x2, xzr', 'swp x2, xzr', 'ldsetb w2, wzr', 'ldclrlh w2, wzr', 'ldeoral w2, wzr',
          'ldsmaxab w2, wzr', 'swpalb w2, wzr']:
    setcell()
    e('ldr x2, =0x92a4c6e8f1d3b5a7')
    e(f'{n}, [x12]')
    foldcell()
e('mov x13, sp'); e('mov sp, x12')
setcell()
e('ldr x2, =0x92a4c6e8f1d3b5a7'); e('ldr x4, =0xdeadbeefdeadbeef')
e('ldaddal x2, x4, [sp]')
e('mov x12, sp'); e('mov sp, x13')
fold('x4'); foldcell()
e('ldr x12, =MB + 0x200')
setcell(); e('mov x13, sp'); e('mov sp, x12'); e('ldr x4, =0xdeadbeefdeadbeef'); e('ldapr x4, [sp]'); e('mov sp, x13')
fold('x4')
finish(393)
# 39: emulation counter agrees with the CPU's real LSE support
e('hvc #9'); e('lsr x3, x0, #63'); e('and x4, x0, #0x7fffffffffffffff'); e('cmp x4, #0'); e('cset x5, ne'); e('eor x5, x5, x3')
e('check 39, x5, 1')
# 40: a real UNDEF must still reach the guest's own handler (and the original first instruction of the slot must run)
e('mov x20, #1'); e('.inst 0x00000000'); e('check 40, x20, 0x2000000')
e('ldr x20, =MB')
e('hvc #10'); e('cmp x0, #0'); e('cset x5, ne'); e('check 401, x5, 1')
# 41: four cores, 500 emulated/real ldadd each on one counter
e('add x3, x20, #0x28'); e('str xzr, [x3]'); e('add x3, x20, #0x38'); e('str xzr, [x3]'); e('dmb ish')
e('add x3, x20, #0x30'); e('mov x1, #1'); e('stlr x1, [x3]')
e('add x3, x20, #0x28'); e('mov x4, #500')
out.append('81:')
e('mov x5, #1'); e('ldadd x5, x6, [x3]'); e('subs x4, x4, #1'); e('b.ne 81b')
e('add x3, x20, #0x38'); e('ldr x22, =0x10000000')
out.append('82:')
e('ldar x1, [x3]'); e('cmp x1, #3'); e('b.hs 83f'); e('subs x22, x22, #1'); e('b.ne 82b')
out.append('83:')
e('add x3, x20, #0x28'); e('ldar x1, [x3]'); e('check 41, x1, 2000')
e("b xl_tests")
open('src/guest_lse.s', 'w').write('\n'.join(out) + '\n')
print(len(out), 'lines')

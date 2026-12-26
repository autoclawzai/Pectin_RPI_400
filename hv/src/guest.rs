//! Test guest (EL1). It believes it has 16 KiB pages. Written in assembly so that
//! it never calls into hypervisor code, which stage 2 hides from it.
use core::arch::global_asm;

use crate::plat::RAM;

pub const STACK_TOP: u64 = RAM + 0x48_0000;
pub fn entry_addr() -> u64 {
    extern "C" { static guest_entry: u8; }
    core::ptr::addr_of!(guest_entry) as u64
}

global_asm!(r#"
.arch_extension lse
.arch_extension rcpc
.equ L2, {ram} + 0x500000   // guest 16K tables
.equ L3, {ram} + 0x504000
.equ HI_L2, {ram} + 0x508000
.equ PA_A, {ram} + 0x600000
.equ PA_B, {ram} + 0x604000
.equ ROOTS8, {ram} + 0x520000   // eight extra guest address spaces (root + L3, 32 KiB each)
.equ DATA0, {ram} + 0x1800000   // their data pages
.equ MB,    {ram} + 0x1900000   // mailbox shared by the four cores
.equ VA,     0x02000000   // second 32 MiB slot of TTBR0
.equ PAGE,   0x707        // page: AF, inner shareable, attr 1
.equ BLOCK,  0x705
.equ PAGEG,  0xf07        // same, but not-global (nG): tagged with the ASID, as an OS does for processes

.macro check id, reg, want
    mov x1, \reg
    ldr x2, =\want
    mov x0, #\id
    hvc #1
.endm

.section .guest, "ax"
.balign 0x800
guest_vectors:
    .rept 4
    .balign 0x80
    b .
    .endr
    .balign 0x80            // synchronous, current EL with SP_ELx
    mrs x20, esr_el1
    mrs x21, elr_el1
    add x21, x21, #4
    msr elr_el1, x21
    eret
    .rept 11
    .balign 0x80
    b .
    .endr

.global guest_entry
guest_entry:
    ldr x0, =guest_vectors
    msr vbar_el1, x0
    mrs x3, id_aa64mmfr0_el1
    ubfx x3, x3, #20, #4
    check 1, x3, 1                       // guest sees 16K support

    ldr x0, =L2
    ldr x1, ={ram} + BLOCK               // identity map the first 32 MiB of RAM
    str x1, [x0, #(({ram} >> 25) * 8)]
    ldr x1, =L3 + 3
    str x1, [x0, #(1 * 8)]               // VA 32..64 MiB via L3
    ldr x0, =L3
    ldr x1, =PA_A + PAGE
    str x1, [x0]

    mov x0, #0xff00
    msr mair_el1, x0
    // T0SZ = T1SZ = 28, 16K granules, inner shareable, write-back
    ldr x0, =(28 | (1<<8) | (1<<10) | (3<<12) | (2<<14) | (28<<16) | (1<<24) | (1<<26) | (3<<28) | (1<<30) | (1<<32))
    msr tcr_el1, x0
    ldr x0, =L2
    msr ttbr0_el1, x0
    ldr x0, =HI_L2
    msr ttbr1_el1, x0
    isb
    mrs x0, sctlr_el1
    orr x0, x0, #1
    orr x0, x0, #(1 << 2)               // data cache
    orr x0, x0, #(1 << 12)              // instruction cache
    msr sctlr_el1, x0
    isb
    mrs x3, tcr_el1
    ubfx x3, x3, #14, #2
    check 2, x3, 2                       // guest reads back its own 16K setting
    "#,
    // ---- tests with the MMU on ----
    r#"
    ldr x4, =VA
    mov x5, #0
3:  add x6, x4, x5
    add x7, x5, #0xA0
    str x7, [x6]                         // write each 4K quarter through the 16K page
    add x5, x5, #0x1000
    cmp x5, #0x4000
    b.ne 3b
    ldr x8, =PA_A
    ldr x3, [x8]
    check 3, x3, 0xA0
    ldr x3, [x8, #0x1000]
    check 4, x3, 0x10A0
    add x9, x8, #0x3000
    ldr x3, [x9]
    check 5, x3, 0x30A0

    ldr x8, =PA_B
    mov x1, #0xBB
    add x9, x8, #0x3000
    str x1, [x9]
    ldr x0, =L3
    ldr x1, =PA_B + PAGE
    str x1, [x0]                         // live remap (traps)
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    add x9, x4, #0x3000
    ldr x3, [x9]
    check 6, x3, 0xBB

    ldr x0, =L3                          // hvc checks clobber x0-x2
    str xzr, [x0]                        // unmap
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    mov x20, #0
    ldr x3, [x4]                         // must fault into the guest
    lsr x3, x20, #26
    check 7, x3, 0x25

    ldr x0, =L3
    ldr x1, =PA_A + PAGE                 // map again, no TLBI needed
    str x1, [x0]
    dsb ish
    isb
    ldr x3, [x4]
    check 8, x3, 0xA0

    // upper half (TTBR1): add an L3 table while running
    ldr x0, =HI_L2
    ldr x1, =L3 + 3
    str x1, [x0]
    dsb ish
    isb
    ldr x4, =0xfffffff000000000
    ldr x3, [x4]
    check 9, x3, 0xA0

    // 1000 remaps, alternating A and B
    ldr x0, =L3
    mov x10, #1000
    mov x15, #0
    ldr x11, =PA_A + PAGE
    ldr x12, =PA_B + PAGE
    ldr x4, =VA + 0x3000
4:  tst x10, #1
    csel x1, x12, x11, ne
    str x1, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    ldr x3, [x4]
    mov x13, #0xBB
    ldr x14, =0x30A0
    tst x10, #1
    csel x13, x13, x14, ne
    cmp x3, x13
    cinc x15, x15, ne
    subs x10, x10, #1
    b.ne 4b
    check 10, x3, 0xBB                   // last iteration used B
    check 11, x15, 0                     // stale translations seen in 1000 remaps

    // ---- Phase 1C: pairs, writeback, tables added and removed without a rebuild ----
    ldr x8, =PA_A
    ldr x9, =0x7777
    str x9, [x8, #0x100]
    ldr x8, =PA_B
    ldr x9, =0x8888
    str x9, [x8, #0x100]
    ldr x0, =L3 + 32
    ldr x1, =PA_A + PAGE
    ldr x2, =PA_B + PAGE
    stp x1, x2, [x0], #16                // post-index pair: entries 4 and 5
    mov x19, x0
    dsb ish
    isb
    ldr x4, =VA + 0x10000
    ldr x3, [x4, #0x100]
    check 12, x3, 0x7777
    ldr x4, =VA + 0x14000
    ldr x3, [x4, #0x100]
    check 13, x3, 0x8888
    ldr x2, =L3 + 48
    mov x1, x19
    mov x0, #14
    hvc #1                               // writeback register

    ldr x0, =L3 + 64
    ldr x1, =PA_A + PAGE
    str x1, [x0, #8]!                    // pre-index single store: entry 9
    mov x19, x0
    dsb ish
    isb
    ldr x4, =VA + 0x24000
    ldr x3, [x4, #0x100]
    check 15, x3, 0x7777
    ldr x2, =L3 + 72
    mov x1, x19
    mov x0, #16
    hvc #1

    mov x0, #0
    hvc #4
    mov x19, x0                          // rebuilds so far
    ldr x0, =HI_L2 + 8
    ldr x5, =L3 + 3
    mov x10, #50
12: str x5, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    ldr x4, =0xfffffff002000000 + 0x3000
    ldr x3, [x4]
    str xzr, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    subs x10, x10, #1
    b.ne 12b
    mov x0, #0
    hvc #4
    sub x1, x0, x19
    mov x2, #0
    mov x0, #17
    hvc #1                               // no full rebuild for 50 add+remove cycles
    check 18, x3, 0xBB                   // table mounted: sees page B

    mov x20, #0
    ldr x4, =0xfffffff002000000
    ldr x3, [x4]                         // table removed: must fault
    lsr x3, x20, #26
    check 19, x3, 0x25

    ldr x0, =HI_L2 + 8
    ldr x5, =L3 + 3
    str x5, [x0]                         // mount it again
    dsb ish
    isb
    ldr x4, =0xfffffff002000000 + 0x3000
    ldr x3, [x4]
    check 20, x3, 0xBB

    ldr x0, =L3
    ldr x1, =PA_A + PAGE
    str x1, [x0]                         // one edit, seen through every parent
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    ldr x4, =VA
    ldr x3, [x4, #0x100]
    check 21, x3, 0x7777
    ldr x4, =0xfffffff002000000
    ldr x3, [x4, #0x100]
    check 22, x3, 0x7777
    ldr x0, =L3
    ldr x1, =PA_B + PAGE
    str x1, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    str xzr, [x0, #0]                    // unmap again so the benchmarks start clean
    ldr x1, =PA_B + PAGE
    str x1, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    ldr x0, =HI_L2 + 8
    str xzr, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb


    // ---- Phase 1D: random table edits, compared with the guest's real tables ----
    ldr x21, =0x9e3779b97f4a7c15         // LCG seed
    ldr x28, =6364136223846793005
    ldr x27, =1442695040888963407
    mov x22, #1500
    mov x26, #0
13: mul x21, x21, x28
    add x21, x21, x27
    lsr x23, x21, #33
    and x24, x23, #7
    lsr x25, x23, #3
    and x25, x25, #2047
    lsr x1, x23, #16
    and x1, x1, #3
    ldr x2, =PA_A + PAGE
    ldr x3, =PA_B + PAGE
    and x4, x25, #0x3ff
    lsl x4, x4, #14
    ldr x5, ={ram} + 0x700000 + PAGE
    add x4, x4, x5
    cmp x1, #1
    csel x6, x2, xzr, eq
    cmp x1, #2
    csel x6, x3, x6, eq
    cmp x1, #3
    csel x6, x4, x6, eq
    cmp x24, #5
    b.hs 14f
    ldr x0, =L3
    add x0, x0, x25, lsl #3
    lsr x7, x23, #40
    tst x7, #7
    b.ne 16f
    bic x0, x0, #8
    stp x6, x2, [x0]                     // a pair of entries at once
    b 18f
16: str x6, [x0]
    b 18f
14: cmp x24, #7
    b.hs 17f
    and x25, x25, #1
    add x25, x25, #2
    ldr x0, =L2
    add x0, x0, x25, lsl #3
    ldr x5, =L3 + 3
    ldr x7, ={ram} + 0x4000000 + BLOCK
    cmp x1, #2
    csel x6, x7, x5, eq                  // 32 MiB block, or the shared L3 table
    cmp x1, #0
    csel x6, xzr, x6, eq                 // or nothing
    str x6, [x0]
    b 18f
17: and x25, x25, #3
    ldr x0, =HI_L2
    add x0, x0, x25, lsl #3
    ldr x5, =L3 + 3
    tst x1, #1
    csel x6, x5, xzr, ne
    str x6, [x0]
18: subs x22, x22, #1
    b.eq 19f
    tst x22, #31
    b.ne 13b
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    hvc #5                               // full comparison
    add x26, x26, x0
    b 13b
19: dsb ish
    isb
    hvc #5
    add x26, x26, x0
    check 23, x26, 0                     // 1500 random edits, no difference ever seen

    // put the tables back the way the benchmarks expect
    ldr x0, =L3
    mov x9, #2048
20: str xzr, [x0], #8
    subs x9, x9, #1
    b.ne 20b
    ldr x0, =L3
    ldr x1, =PA_B + PAGE
    str x1, [x0]
    ldr x0, =L2
    str xzr, [x0, #16]
    str xzr, [x0, #24]
    ldr x0, =HI_L2
    ldr x5, =L3 + 3
    str x5, [x0]
    str xzr, [x0, #8]
    str xzr, [x0, #16]
    str xzr, [x0, #24]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    hvc #5
    check 24, x0, 0

    // ---- Phase 1D-2: several address spaces, switched without rebuilds ----
    .macro swroot k                      // TTBR0 = root #k, ASID = k + 1, no TLB maintenance
    lsl x10, \k, #15
    add x10, x10, x28
    add x11, \k, #1
    orr x10, x10, x11, lsl #48
    msr ttbr0_el1, x10
    isb
    .endm
    .macro rdroot k                      // read the marker; count it in x24 if it is not root k's
    ldr x4, =VA
    ldr x3, [x4, #0x100]
    mov x5, #0xC000
    add x5, x5, \k
    cmp x3, x5
    cinc x24, x24, ne
    .endm

    ldr x28, =ROOTS8
    mov x9, #0
30: lsl x10, x9, #15
    add x10, x10, x28
    add x11, x10, #0x4000                // this space's own L3 table
    ldr x1, ={ram} + BLOCK
    str x1, [x10, #(({ram} >> 25) * 8)]  // identity map, so the code keeps running
    orr x2, x11, #3
    str x2, [x10, #8]                    // VA 32..64 MiB via its L3
    ldr x12, =DATA0
    add x12, x12, x9, lsl #14
    mov x13, #0xC000
    add x13, x13, x9
    str x13, [x12, #0x100]               // marker: 0xC000 + k
    add x12, x12, #PAGEG
    str x12, [x11]
    add x9, x9, #1
    cmp x9, #8
    b.ne 30b

    mov x24, #0
    mov x9, #0
31: swroot x9                            // priming round: four spaces get built (misses)
    rdroot x9
    add x9, x9, #1
    cmp x9, #4
    b.ne 31b
    mov x0, #0
    hvc #4
    mov x19, x0                          // full rebuilds so far
    mov x0, #0
    hvc #6
    mov x25, x0                          // cache misses so far
    mov x22, #100
33: mov x9, #0
32: swroot x9
    rdroot x9
    add x9, x9, #1
    cmp x9, #4
    b.ne 32b
    subs x22, x22, #1
    b.ne 33b
    check 25, x24, 0                     // 400 switches, always the right space
    mov x0, #0
    hvc #4
    sub x1, x0, x19
    mov x2, #0
    mov x0, #26
    hvc #1                               // not a single full rebuild
    mov x0, #0
    hvc #6
    sub x1, x0, x25
    mov x2, #0
    mov x0, #27
    hvc #1                               // not a single cache miss after the first round

    mov x24, #0                          // eight spaces through six cache slots
    mov x0, #0
    hvc #7
    mov x25, x0                          // evictions so far
    mov x22, #50
35: mov x9, #0
34: swroot x9
    rdroot x9
    add x9, x9, #1
    cmp x9, #8
    b.ne 34b
    subs x22, x22, #1
    b.ne 35b
    check 28, x24, 0
    mov x0, #0
    hvc #7
    sub x3, x0, x25
    cmp x3, #0
    cset x3, ne
    check 29, x3, 1                      // the cache really had to evict

    mov x24, #0                          // edit the tables of spaces we are not using
    mov x9, #3
36: lsl x10, x9, #15
    add x10, x10, x28
    add x11, x10, #0x4000
    ldr x12, =DATA0
    add x13, x9, #1
    add x12, x12, x13, lsl #14
    add x12, x12, #PAGEG
    str x12, [x11]                       // space k now maps the next data page
    ldr x13, =0x0000deadbeef4003
    str x13, [x10, #(7 * 8)]             // junk "table" in its L2 ...
    str xzr, [x10, #(7 * 8)]             // ... and gone again
    add x9, x9, #1
    cmp x9, #6
    b.ne 36b
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    mov x9, #3
37: swroot x9
    ldr x4, =VA
    ldr x3, [x4, #0x100]
    mov x5, #0xC001
    add x5, x5, x9
    cmp x3, x5
    cinc x24, x24, ne
    add x9, x9, #1
    cmp x9, #6
    b.ne 37b
    check 30, x24, 0

    hvc #5
    mov x26, x0                          // all cached spaces against the guest's tables
    ldr x0, =L2
    msr ttbr0_el1, x0                    // back to the original space (ASID 0)
    isb
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    hvc #5
    add x26, x26, x0
    check 31, x26, 0
    ldr x11, =PA_A + PAGE                // the benchmarks below use these
    ldr x12, =PA_B + PAGE

    // ---- Phase 1D-3: four cores ----
    ldr x20, =MB
    mov x9, #0
60: str xzr, [x20, x9]                   // clear the mailbox
    add x9, x9, #8
    cmp x9, #0x400
    b.ne 60b
    dsb ish
    mov x0, #0
    hvc #4
    mov x27, x0                          // full rebuilds so far
    mov x19, #1
61: ldr x2, =guest_sec
    mov x1, x19
    mov x3, x19
    hvc #8                               // start core x1 at x2 with x0 = x3 (like PSCI CPU_ON)
    add x19, x19, #1
    cmp x19, #4
    b.ne 61b
    ldr x22, =0x10000000
62: ldar x1, [x20]
    cmp x1, #3
    b.hs 63f
    subs x22, x22, #1
    b.ne 62b
63: check 32, x1, 3                      // three more cores came up and turned their MMU on
    mov x19, #0
    b mc_body
mc_done:
    mov x24, #0
    mov x25, #0
    mov x26, #0
    mov x9, #0
64: add x1, x20, x9, lsl #3
    ldr x2, [x1, #0x100]
    ldr x3, [x1, #0x140]
    ldr x4, [x1, #0x180]
    add x24, x24, x2                     // T33 wrong reads, all cores
    add x25, x25, x3
    add x26, x26, x4
    add x9, x9, #1
    cmp x9, #4
    b.ne 64b
    check 33, x24, 0                     // all four cores switching spaces at once
    check 34, x25, 0                     // a leaf edit on one core, seen by all (IS TLB invalidate)
    check 35, x26, 0                     // all four cores editing shared tables at once
    hvc #5
    mov x26, x0
    check 36, x26, 0                     // shadow tables still match the guest's
    mov x0, #0
    hvc #4
    sub x1, x0, x27
    mov x2, #0
    mov x0, #37
    hvc #1                               // no full rebuild while the cores ran
    b lse_tests                          // Phase 2A: LSE / RCpc on a CPU that may lack them
lse_back:
    ldr x11, =PA_A + PAGE
    ldr x12, =PA_B + PAGE

    // ---- speed ----
    .macro tick reg
    isb
    mrs \reg, pmccntr_el0
    isb
    .endm
    .macro report id, n
    sub x1, x17, x16
    mov x0, #\id
    mov x2, #\n
    hvc #3
    .endm

    mov x10, #1000
    tick x16
5:  subs x10, x10, #1
    b.ne 5b
    tick x17
    report 0, 1000

    ldr x5, =PA_B
    mov x10, #1000
    tick x16
6:  str x10, [x5]
    dsb ish
    isb
    ldr x3, [x5]
    subs x10, x10, #1
    b.ne 6b
    tick x17
    report 1, 1000

    mov x10, #1000
    tick x16
7:  hvc #2
    subs x10, x10, #1
    b.ne 7b
    tick x17
    report 2, 1000

    ldr x0, =L3
    ldr x4, =VA + 0x3000
    mov x10, #1000
    tick x16
8:  tst x10, #1
    csel x1, x12, x11, ne
    str x1, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    ldr x3, [x4]
    subs x10, x10, #1
    b.ne 8b
    tick x17
    report 3, 1000

    ldr x0, =HI_L2 + 8
    ldr x5, =L3 + 3
    mov x10, #100
    tick x16
9:  str x5, [x0]
    dsb ish
    str xzr, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    subs x10, x10, #1
    b.ne 9b
    tick x17
    report 4, 100
    hvc #0
    .ltorg

// ---- cores 1..3 start here, with the MMU off and their number in x0 ----
guest_sec:
    mov x19, x0
    ldr x0, =guest_vectors
    msr vbar_el1, x0
    mov x0, #0xff00
    msr mair_el1, x0
    ldr x0, =(28 | (1<<8) | (1<<10) | (3<<12) | (2<<14) | (28<<16) | (1<<24) | (1<<26) | (3<<28) | (1<<30) | (1<<32))
    msr tcr_el1, x0
    ldr x0, =L2
    msr ttbr0_el1, x0
    ldr x0, =HI_L2
    msr ttbr1_el1, x0
    isb
    mrs x0, sctlr_el1
    orr x0, x0, #1
    orr x0, x0, #(1 << 2)
    orr x0, x0, #(1 << 12)
    msr sctlr_el1, x0
    isb
    ldr x20, =MB
    ldr x28, =ROOTS8
65: ldaxr x1, [x20]
    add x1, x1, #1
    stlxr w2, x1, [x20]
    cbnz w2, 65b                         // alive += 1
    // fall into the common tests

.macro barrier n
    add x14, x20, #0x10
80: ldaxr x15, [x14]
    add x15, x15, #1
    stlxr w16, x15, [x14]
    cbnz w16, 80b
    mov x15, #(4 * \n)
    ldr x17, =0x10000000
81: ldar x16, [x14]
    cmp x16, x15
    b.hs 82f
    subs x17, x17, #1
    b.ne 81b
82:
.endm

mc_body:
    ldr x20, =MB
    ldr x28, =ROOTS8
    // T33: all cores switch between the same four spaces
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    barrier 1
    mov x24, #0
    mov x22, #100
70: mov x9, #0
71: swroot x9
    rdroot x9
    add x9, x9, #1
    cmp x9, #3                           // spaces 0..2 (3..5 were edited by test 30)
    b.ne 71b
    subs x22, x22, #1
    b.ne 70b
    add x1, x20, x19, lsl #3
    str x24, [x1, #0x100]
    // T34: core 0 edits a leaf, everybody must see it after its TLB invalidation
    ldr x0, =L2
    msr ttbr0_el1, x0
    isb
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    mov x24, #0
    ldr x4, =VA
    ldr x3, [x4, #0x100]
    ldr x5, =0x8888
    cmp x3, x5
    cinc x24, x24, ne                    // everybody sees page B first
    barrier 2
    cbnz x19, 73f
    ldr x0, =L3
    ldr x1, =PA_A + PAGE
    str x1, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    mov x1, #1
    add x2, x20, #0x20
    stlr x1, [x2]
73: ldr x22, =0x10000000
74: add x2, x20, #0x20
    ldar x1, [x2]
    cbnz x1, 75f
    subs x22, x22, #1
    b.ne 74b
75: ldr x4, =VA
    ldr x3, [x4, #0x100]
    ldr x5, =0x7777
    cmp x3, x5
    cinc x24, x24, ne                    // and then page A
    add x1, x20, x19, lsl #3
    str x24, [x1, #0x140]
    // T35: every core keeps remapping its own page of the shared L3 table
    barrier 3
    mov x24, #0
    add x25, x19, #16
    ldr x0, =L3
    add x0, x0, x25, lsl #3
    ldr x4, =VA
    add x4, x4, x25, lsl #14
    ldr x11, =PA_A + PAGE
    ldr x12, =PA_B + PAGE
    mov x22, #300
76: tst x22, #1
    csel x1, x11, x12, ne
    str x1, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    ldr x3, [x4, #0x100]
    ldr x5, =0x7777
    ldr x6, =0x8888
    tst x22, #1
    csel x5, x5, x6, ne
    cmp x3, x5
    cinc x24, x24, ne
    subs x22, x22, #1
    b.ne 76b
    str xzr, [x0]
    dsb ish
    tlbi vmalle1
    dsb ish
    isb
    add x1, x20, x19, lsl #3
    str x24, [x1, #0x180]
    barrier 4
    cbz x19, mc_done
77: add x2, x20, #0x30                   // wait for core 0's go (test 41)
    ldar x1, [x2]
    cbnz x1, 78f
    yield
    b 77b
78: add x3, x20, #0x28
    mov x4, #500
79: mov x5, #1
    ldadd x5, x6, [x3]
    subs x4, x4, #1
    b.ne 79b
    add x3, x20, #0x38
    mov x5, #1
    ldadd x5, x6, [x3]
80: wfe
    b 80b
    .ltorg
"#,
    include_str!("guest_lse.s"),
    include_str!("guest_xl.s"),
    ".ltorg",
    ram = const RAM,
);

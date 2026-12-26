//! Phase 1: run a guest that uses 16 KiB pages on a CPU with only 4 KiB pages
//! (Cortex-A72). The guest's page tables are shadowed with 4 KiB tables; stage 2
//! write-protects the guest's table pages so that every edit traps to EL2.
#![no_std]
#![no_main]

mod guest;
mod mmu;
mod plat;
mod vec;

use core::arch::{asm, global_asm};
use core::fmt::Write;
use core::sync::atomic::{AtomicU32, Ordering};

pub struct Uart;
impl Write for Uart {
    fn write_str(&mut self, s: &str) -> core::fmt::Result {
        s.bytes().for_each(plat::put);
        Ok(())
    }
}
macro_rules! println { ($($a:tt)*) => {{ use core::fmt::Write as _; let _ = writeln!($crate::Uart, $($a)*); }} }
pub(crate) use println;

#[macro_export]
macro_rules! mrs { ($r:literal) => {{ let v: u64; unsafe { core::arch::asm!(concat!("mrs {}, ", $r), out(reg) v) }; v }} }
#[macro_export]
macro_rules! msr { ($r:literal, $v:expr) => { #[allow(unused_unsafe)] unsafe { core::arch::asm!(concat!("msr ", $r, ", {}"), in(reg) $v as u64) } } }

global_asm!(r#"
.section .text.boot
.global _start
_start:
    ldr x0, =__stack_top
    mov sp, x0
    ldr x0, =__bss_start
    ldr x1, =__bss_end
1:  cmp x0, x1
    b.hs 2f
    str xzr, [x0], #8
    b 1b
2:  bl hv_main
3:  wfe
    b 3b

// Other cores arrive here with the MMU off: from the Pi spin table, or from PSCI CPU_ON.
.global secondary_start
secondary_start:
    mrs x1, mpidr_el1
    and x1, x1, #3
    ldr x2, =sec_stacks
    add x2, x2, x1, lsl #14
    add x2, x2, #0x4000
    mov sp, x2
    mov x0, x1
    bl sec_main
4:  wfe
    b 4b

.macro bad n
    .balign 0x80
    mov x0, #\n
    b hv_bad
.endm
.text
.balign 0x800
.global vectors
vectors:
    bad 0
    bad 1
    bad 2
    bad 3
    bad 4
    bad 5
    bad 6
    bad 7
    .balign 0x80
    b guest_sync
    bad 9
    bad 10
    bad 11
    bad 12
    bad 13
    bad 14
    bad 15

guest_sync:
    sub sp, sp, #256
    stp x0, x1, [sp, #0]
    stp x2, x3, [sp, #16]
    stp x4, x5, [sp, #32]
    stp x6, x7, [sp, #48]
    stp x8, x9, [sp, #64]
    stp x10, x11, [sp, #80]
    stp x12, x13, [sp, #96]
    stp x14, x15, [sp, #112]
    stp x16, x17, [sp, #128]
    stp x18, x19, [sp, #144]
    stp x20, x21, [sp, #160]
    stp x22, x23, [sp, #176]
    stp x24, x25, [sp, #192]
    stp x26, x27, [sp, #208]
    stp x28, x29, [sp, #224]
    str x30, [sp, #240]
    mov x0, sp
    bl hv_trap
    ldp x0, x1, [sp, #0]
    ldp x2, x3, [sp, #16]
    ldp x4, x5, [sp, #32]
    ldp x6, x7, [sp, #48]
    ldp x8, x9, [sp, #64]
    ldp x10, x11, [sp, #80]
    ldp x12, x13, [sp, #96]
    ldp x14, x15, [sp, #112]
    ldp x16, x17, [sp, #128]
    ldp x18, x19, [sp, #144]
    ldp x20, x21, [sp, #160]
    ldp x22, x23, [sp, #176]
    ldp x24, x25, [sp, #192]
    ldp x26, x27, [sp, #208]
    ldp x28, x29, [sp, #224]
    ldr x30, [sp, #240]
    add sp, sp, #256
    eret
"#);

#[no_mangle]
extern "C" fn hv_bad(n: u64) -> ! {
    println!("HV: unexpected exception vector {} esr={:#x} elr={:#x} far={:#x}",
             n, mrs!("esr_el2"), mrs!("elr_el2"), mrs!("far_el2"));
    off()
}

pub(crate) use plat::off;

/// One big lock: every guest trap is handled with it held, so the shadow tables, stage 2 and
/// the statistics only ever change under one core at a time. The guests run in parallel.
static LOCK: AtomicU32 = AtomicU32::new(0);
fn lock() { while LOCK.compare_exchange_weak(0, 1, Ordering::Acquire, Ordering::Relaxed).is_err() { core::hint::spin_loop() } }
fn unlock() { LOCK.store(0, Ordering::Release) }

#[repr(C, align(16))]
struct Stacks([u8; 4 * 0x4000]);
#[no_mangle]
#[allow(non_upper_case_globals)]
static mut sec_stacks: Stacks = Stacks([0; 4 * 0x4000]);
/// Where each secondary core's guest starts: (entry, context in x0).
static mut STARTUP: [(u64, u64); mmu::NCORES] = [(0, 0); mmu::NCORES];

#[derive(Default)]
struct Stats { table_writes: u64, sysreg: u64, tlbi: u64, rebuilds: u64 }
static mut STATS: Stats = Stats { table_writes: 0, sysreg: 0, tlbi: 0, rebuilds: 0 };
static mut FAILS: u32 = 0;
fn stats() -> &'static mut Stats { unsafe { &mut *core::ptr::addr_of_mut!(STATS) } }

#[no_mangle]
extern "C" fn hv_main() {
    msr!("vbar_el2", { extern "C" { static vectors: u8; } core::ptr::addr_of!(vectors) as u64 });
    plat::uart_init();
    println!("HV: start");
    plat::watchdog(15);
    plat::invalidate_caches();
    println!("HV: EL{}  MMFR0={:#x} (TGran16={})", (mrs!("CurrentEL") >> 2) & 3,
             mrs!("id_aa64mmfr0_el1"), (mrs!("id_aa64mmfr0_el1") >> 20) & 0xf);
    mmu::init_el2_and_stage2();
    println!("HV: EL2 MMU on");
    plat::pmu_init();
    enter_guest(guest::entry_addr(), 0, guest::STACK_TOP)
}

/// Drop to EL1 at `entry` with the MMU off and `ctx` in x0.
fn enter_guest(entry: u64, ctx: u64, sp: u64) -> ! {
    // VM, TID3, TTLB, TVM, RW, TRVM, DC
    msr!("hcr_el2", (1u64 << 0) | (1 << 18) | (1 << 25) | (1 << 26) | (1 << 30) | (1 << 31) | (1 << 12));
    msr!("sctlr_el1", 0x30d0_0800u64);
    msr!("spsr_el2", 0x3c5u64);
    msr!("elr_el2", entry);
    msr!("sp_el1", sp);
    unsafe { asm!("dsb sy", "isb", "eret", in("x0") ctx, options(noreturn)) }
}

/// Entry of cores 1..3, after `secondary_start` has given them a stack.
#[no_mangle]
extern "C" fn sec_main(id: u64) -> ! {
    msr!("vbar_el2", { extern "C" { static vectors: u8; } core::ptr::addr_of!(vectors) as u64 });
    unsafe { asm!("dsb sy", "ic iallu", "dsb sy", "isb") };
    mmu::enable_el2_and_stage2();
    lock();
    let (entry, ctx) = unsafe { STARTUP[id as usize] };
    println!("HV: core {} up, guest entry {:#x}", id, entry);
    unlock();
    enter_guest(entry, ctx, 0)
}

fn cpu_on(core: u64, entry: u64, ctx: u64) {
    extern "C" { fn secondary_start(); }
    unsafe { STARTUP[core as usize] = (entry, ctx); }
    plat::cpu_on(core, secondary_start as usize as u64);
}

#[repr(C)]
pub struct Frame { pub x: [u64; 31] }

#[no_mangle]
extern "C" fn hv_trap(f: &mut Frame) {
    lock();
    trap(f);
    unlock();
}

fn trap(f: &mut Frame) {
    let esr = mrs!("esr_el2");
    let elr = mrs!("elr_el2");
    let ec = esr >> 26;
    vec::check();
    match ec {
        0x16 if esr & 0xf000 == 0xe000 => vec::trap(f),
        0x16 if (0x1000..0xe000).contains(&(esr & 0xffff)) => vec::site(f, esr & 0xffff),
        0x16 => hypercall(esr & 0xffff, f),
        0x18 => {
            sysreg(esr, f);
            msr!("elr_el2", elr + 4);
        }
        0x24 => {
            table_write(esr, f);
            msr!("elr_el2", elr + 4);
        }
        _ => {
            println!("HV: unhandled EC={:#x} esr={:#x} elr={:#x} far={:#x}", ec, esr, elr, mrs!("far_el2"));
            off()
        }
    }
}

/// Guest virtual to guest physical through the guest's own stage 1.
/// kind: 0 = EL1 read, 1 = EL1 write, 2 = EL0 read, 3 = EL0 write. None if it does not translate.
pub fn translate_opt(va: u64, kind: u64) -> Option<u64> {
    let par: u64;
    unsafe {
        match kind {
            0 => asm!("at s1e1r, {}", "isb", "mrs {}, par_el1", in(reg) va, out(reg) par),
            1 => asm!("at s1e1w, {}", "isb", "mrs {}, par_el1", in(reg) va, out(reg) par),
            2 => asm!("at s1e0r, {}", "isb", "mrs {}, par_el1", in(reg) va, out(reg) par),
            _ => asm!("at s1e0w, {}", "isb", "mrs {}, par_el1", in(reg) va, out(reg) par),
        }
    }
    // With stage 2 on, AT returns the guest physical (intermediate) address.
    if par & 1 == 0 { Some((par & 0x0000_ffff_ffff_f000) | (va & 0xfff)) } else { None }
}

fn translate(va: u64, write: bool) -> u64 {
    translate_opt(va, write as u64).unwrap_or(va)
}

fn reg(f: &Frame, n: u32) -> u64 {
    if n == 31 { 0 } else { f.x[n as usize] }
}

/// A store to a write-protected guest table page: perform it, then update the shadow.
fn table_write(esr: u64, f: &mut Frame) {
    let permission = esr & 0x3c == 0x0c;
    let write = esr & (1 << 6) != 0;
    let far = mrs!("far_el2");
    if !(permission && write) {
        println!("HV: unsupported stage-2 fault esr={:#x} far={:#x}", esr, far);
        off()
    }
    let ipa = translate(far, true);
    stats().table_writes += 1;
    let isv = esr & (1 << 24) != 0;
    if isv && (esr >> 22) & 3 == 3 {
        mmu::guest_table_store(ipa, reg(f, ((esr >> 16) & 31) as u32));
        return;
    }
    // No syndrome (pairs, writeback forms): decode the instruction ourselves.
    let elr = mrs!("elr_el2");
    let ins = unsafe { core::ptr::read_volatile(translate(elr, false) as *const u32) };
    let rt = ins & 31;
    let rn = (ins >> 5) & 31;
    let base = if rn == 31 { mrs!("sp_el1") } else { f.x[rn as usize] };
    let (pair, imm, writeback, preindex);
    if ins & 0xfe40_0000 == 0xa800_0000 && (ins >> 23) & 3 != 0 {
        // STP Xt, Xt2: post-index (1), signed offset (2), pre-index (3)
        let mode = (ins >> 23) & 3;
        pair = true;
        imm = ((((ins >> 15) & 0x7f) as i64) << 57 >> 57) << 3;
        writeback = mode != 2;
        preindex = mode != 1;
    } else if ins & 0xffe0_0000 == 0xf800_0000 && (ins >> 10) & 3 != 2 {
        // STUR / STR Xt with unscaled offset, post- or pre-index
        let idx = (ins >> 10) & 3;
        pair = false;
        imm = ((((ins >> 12) & 0x1ff) as i64) << 55) >> 55;
        writeback = idx != 0;
        preindex = idx != 1;
    } else {
        println!("HV: cannot emulate store {:#010x} at {:#x} (far={:#x})", ins, elr, far);
        off()
    }
    let addr = if preindex { base.wrapping_add(imm as u64) } else { base };
    let first = ipa.wrapping_sub(far.wrapping_sub(addr));
    mmu::guest_table_store(first, reg(f, rt));
    if pair { mmu::guest_table_store(first + 8, reg(f, (ins >> 10) & 31)); }
    if writeback {
        let nb = base.wrapping_add(imm as u64);
        if rn == 31 { msr!("sp_el1", nb) } else { f.x[rn as usize] = nb }
    }
}

/// Forward a guest TLB invalidation. One 16 KiB page is four 4 KiB shadow pages.
fn tlbi(op1: u64, crm: u64, op2: u64, x: u64) {
    stats().tlbi += 1;
    if op1 != 0 || !(crm == 3 || crm == 7) {
        mmu::flush_guest_tlb();
        return;
    }
    unsafe {
        match op2 {
            0 => asm!("tlbi vmalle1is"),
            2 => asm!("tlbi aside1is, {}", in(reg) x),
            1 | 3 | 5 | 7 => {
                for i in 0..4u64 {
                    let a = (x & !3) + i;
                    match op2 {
                        1 => asm!("tlbi vae1is, {}", in(reg) a),
                        3 => asm!("tlbi vaae1is, {}", in(reg) a),
                        5 => asm!("tlbi vale1is, {}", in(reg) a),
                        _ => asm!("tlbi vaale1is, {}", in(reg) a),
                    }
                }
            }
            _ => mmu::flush_guest_tlb(),
        }
        asm!("dsb ish", "isb");
    }
}

fn sysreg(esr: u64, f: &mut Frame) {
    let read = esr & 1 != 0;
    let crm = (esr >> 1) & 15;
    let rt = ((esr >> 5) & 31) as usize;
    let crn = (esr >> 10) & 15;
    let op1 = (esr >> 14) & 7;
    let op2 = (esr >> 17) & 7;
    let op0 = (esr >> 20) & 3;
    let val = if rt == 31 { 0 } else { f.x[rt] };

    if op0 == 1 && crn == 8 {
        tlbi(op1, crm, op2, val);
        return;
    }
    if op0 == 3 && op1 == 0 && crn == 0 && read {
        // ID registers: advertise 16 KiB granule support, pass the others through.
        let v = match (crm, op2) {
            (7, 0) => (mrs!("id_aa64mmfr0_el1") & !(0xf << 20)) | (1 << 20),
            (7, 1) => mrs!("id_aa64mmfr1_el1"),
            // We emulate LSE atomics (Atomic = 2) and LDAPR (LRCPC = 1).
            (6, 0) => { let r = mrs!("id_aa64isar0_el1"); if (r >> 20) & 0xf >= 2 { r } else { (r & !(0xf << 20)) | (2 << 20) } }
            (6, 1) => { let r = mrs!("id_aa64isar1_el1"); if (r >> 20) & 0xf >= 1 { r } else { (r & !(0xf << 20)) | (1 << 20) } }
            (4, 0) => mrs!("id_aa64pfr0_el1"),
            (4, 1) => mrs!("id_aa64pfr1_el1"),
            (5, 0) => mrs!("id_aa64dfr0_el1"),
            _ => 0,
        };
        if rt != 31 { f.x[rt] = v; }
        return;
    }

    stats().sysreg += 1;
    let v = mmu::vregs();
    macro_rules! real {
        ($r:literal) => {{ if read { mrs!($r) } else { msr!($r, val); 0 } }};
    }
    let out = match (op0, op1, crn, crm, op2) {
        (3, 0, 1, 0, 0) => { if read { v.sctlr } else { v.sctlr = val; mmu::apply(); 0 } }
        (3, 0, 2, 0, 0) => { if read { v.ttbr0 } else { v.ttbr0 = val; mmu::apply_ttbr0(); 0 } }
        (3, 0, 2, 0, 1) => { if read { v.ttbr1 } else { v.ttbr1 = val; mmu::apply(); 0 } }
        (3, 0, 2, 0, 2) => { if read { v.tcr } else { v.tcr = val; mmu::apply(); 0 } }
        (3, 0, 10, 2, 0) => real!("mair_el1"),
        (3, 0, 10, 3, 0) => real!("amair_el1"),
        (3, 0, 5, 1, 0) => real!("afsr0_el1"),
        (3, 0, 5, 1, 1) => real!("afsr1_el1"),
        (3, 0, 5, 2, 0) => real!("esr_el1"),
        (3, 0, 6, 0, 0) => real!("far_el1"),
        (3, 0, 13, 0, 1) => real!("contextidr_el1"),
        _ => {
            println!("HV: unhandled sysreg op0={} op1={} crn={} crm={} op2={}", op0, op1, crn, crm, op2);
            off()
        }
    };
    if read && rt != 31 { f.x[rt] = out; }
}

fn hypercall(id: u64, f: &mut Frame) {
    match id {
        2 => {}
        8 => { cpu_on(f.x[1], f.x[2], f.x[3]); f.x[0] = 0; }
        9 => f.x[0] = vec::emulated() | ((vec::real_lse() as u64) << 63),
        10 => f.x[0] = vec::forwarded(),
        11 => vec::set_table(f.x[1], f.x[2]),
        12 => f.x[0] = vec::site_hits(),
        4 => f.x[0] = stats().rebuilds,
        5 => f.x[0] = mmu::verify(),
        6 => f.x[0] = mmu::misses(),
        7 => f.x[0] = mmu::evicts(),
        3 => {
            let name = ["empty loop", "plain store+load", "null hypercall", "trapped remap", "table add+remove"]
                .get(f.x[0] as usize).copied().unwrap_or("?");
            let per = f.x[1] / f.x[2].max(1);
            println!("  bench {}: {} cycles each (n={})", name, per, f.x[2]);
        }
        1 => {
            let ok = f.x[1] == f.x[2];
            if !ok { unsafe { FAILS += 1 } }
            println!("  test {:2}: {}  got={:#x} want={:#x}", f.x[0], if ok { "PASS" } else { "FAIL" }, f.x[1], f.x[2]);
        }
        _ => {
            let s = stats();
            println!("HV: traps: table_writes={} sysreg={} tlbi={} full_rebuilds={}",
                     s.table_writes, s.sysreg, s.tlbi, s.rebuilds);
            mmu::report();
            let fails = unsafe { FAILS };
            println!("RESULT: {}", if fails == 0 { "PASS" } else { "FAIL" });
            off()
        }
    }
}

#[panic_handler]
fn panic(i: &core::panic::PanicInfo) -> ! {
    println!("HV panic: {}", i);
    off()
}

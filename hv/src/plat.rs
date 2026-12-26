//! Board differences: RAM base, console and power-off.
use crate::{mrs, msr};
use core::ptr::{addr_of_mut, read_volatile, write_volatile};

#[cfg(not(any(feature = "pi3", feature = "pi4")))]
pub const RAM: u64 = 0x4000_0000;
#[cfg(any(feature = "pi3", feature = "pi4"))]
pub const RAM: u64 = 0;

#[cfg(feature = "pi4")]
pub const PERIPH: u64 = 0xfe00_0000;
#[cfg(feature = "pi3")]
pub const PERIPH: u64 = 0x3f00_0000;

#[cfg(not(any(feature = "pi3", feature = "pi4")))]
const UART: u64 = 0x0900_0000;
#[cfg(any(feature = "pi3", feature = "pi4"))]
const UART: u64 = PERIPH + 0x20_1000;

fn wr(a: u64, v: u32) { unsafe { write_volatile(a as *mut u32, v) } }
fn rd(a: u64) -> u32 { unsafe { read_volatile(a as *const u32) } }

/// PL011 on GPIO14/15 at 115200 8N1 from the 48 MHz UART clock.
pub fn uart_init() {
    #[cfg(any(feature = "pi3", feature = "pi4"))]
    {
        let fsel = PERIPH + 0x20_0004;
        wr(fsel, (rd(fsel) & !(0o77 << 12)) | (0o44 << 12));
        wr(UART + 0x30, 0);
        wr(UART + 0x44, 0x7ff);
        wr(UART + 0x24, 26);
        wr(UART + 0x28, 3);
        wr(UART + 0x2c, (3 << 5) | (1 << 4));
        wr(UART + 0x30, 0x301);
    }
}

fn putc(b: u8) {
    while rd(UART + 0x18) & (1 << 5) != 0 {}
    wr(UART, b as u32);
}

// Everything printed is kept so that a real board can repeat it until captured.
static mut LOG: [u8; 8192] = [0; 8192];
static mut LEN: usize = 0;

pub fn put(b: u8) {
    unsafe {
        if LEN < 8192 { write_volatile(addr_of_mut!(LOG).cast::<u8>().add(LEN), b); LEN += 1; }
    }
    if b == b'\n' { putc(b'\r'); }
    putc(b);
}

pub fn off() -> ! {
    #[cfg(not(any(feature = "pi3", feature = "pi4")))]
    unsafe { core::arch::asm!("smc #0", in("x0") 0x8400_0008u64, options(noreturn)) }
    #[cfg(any(feature = "pi3", feature = "pi4"))]
    {
        // Send the log three more times in case capture started late, then reset.
        // A tryboot is one-shot, so the reset lands in the normal OS.
        for _ in 0..3 {
            watchdog(15);
            delay(3);
            for b in b"\r\n===== REPEAT =====\r\n" { putc(*b); }
            let n = unsafe { LEN };
            for i in 0..n {
                let b = unsafe { read_volatile(addr_of_mut!(LOG).cast::<u8>().add(i)) };
                if b == b'\n' { putc(b'\r'); }
                putc(b);
            }
        }
        for b in b"\r\nHV: rebooting\r\n" { putc(*b); }
        while rd(UART + 0x18) & (1 << 3) != 0 {}
        watchdog(0);
        loop {}
    }
}

#[cfg(any(feature = "pi3", feature = "pi4"))]
fn delay(secs: u64) {
    let end = mrs!("cntpct_el0") + secs * mrs!("cntfrq_el0");
    while mrs!("cntpct_el0") < end {}
}

/// Full reset after `secs` (at most 15) unless re-armed; 0 means at once.
/// Catches hangs on real boards: nothing else can reset a stuck hypervisor.
pub fn watchdog(secs: u32) {
    #[cfg(any(feature = "pi3", feature = "pi4"))]
    {
        // QEMU's Pi 3 is far too slow for a 15 s limit: arm it on real Pi 4 hardware only.
        if cfg!(not(feature = "pi4")) && secs != 0 { return; }
        const PASSWORD: u32 = 0x5a00_0000;
        let pm = PERIPH + 0x10_0000;
        wr(pm + 0x24, PASSWORD | (secs << 16).max(10));
        wr(pm + 0x1c, PASSWORD | (rd(pm + 0x1c) & !0x30) | 0x20);
    }
    #[cfg(not(any(feature = "pi3", feature = "pi4")))]
    let _ = secs;
}

/// Before the EL2 MMU is on: drop any stale cache lines over the memory we use.
pub fn invalidate_caches() {
    let line = 4u64 << ((mrs!("ctr_el0") >> 16) & 0xf);
    let mut a = RAM + 0x8_0000;
    while a < RAM + 0x80_0000 {
        unsafe { core::arch::asm!("dc ivac, {}", in(reg) a) };
        a += line;
    }
    unsafe { core::arch::asm!("dsb sy", "ic iallu", "dsb sy", "isb") };
}

/// Cycle counter, counting in EL2 as well as EL1.
pub fn pmu_init() {
    msr!("pmccfiltr_el0", 1u64 << 27);
    msr!("pmcntenset_el0", 1u64 << 31);
    msr!("pmcr_el0", mrs!("pmcr_el0") | 1 | (1 << 2) | (1 << 6));
}

/// Start core `core` at `entry` (with the MMU off, at EL2). The Pi firmware parks the other cores
/// in a spin table at 0xd8 (core 0), 0xe0, 0xe8, 0xf0; QEMU's virt board uses PSCI.
pub fn cpu_on(core: u64, entry: u64) {
    // The new core starts with caches and MMU off: what it reads must be in memory, not just in
    // our cache.
    let line = 4u64 << ((mrs!("ctr_el0") >> 16) & 0xf);
    let mut a = RAM + 0x8_0000;
    while a < RAM + 0x40_0000 {
        unsafe { core::arch::asm!("dc civac, {}", in(reg) a) };
        a += line;
    }
    unsafe { core::arch::asm!("dsb sy") };
    #[cfg(any(feature = "pi3", feature = "pi4"))]
    unsafe {
        let slot = 0xd8 + core * 8;
        write_volatile(slot as *mut u64, entry);
        core::arch::asm!("dc civac, {}", "dsb sy", "sev", in(reg) slot);
    }
    #[cfg(not(any(feature = "pi3", feature = "pi4")))]
    unsafe {
        let r: u64;
        core::arch::asm!("smc #0", inout("x0") 0xc400_0003u64 => r, in("x1") core, in("x2") entry, in("x3") core,
                         options(nostack));
        if r != 0 { crate::println!("HV: PSCI CPU_ON core {} failed: {:#x}", core, r); }
    }
}

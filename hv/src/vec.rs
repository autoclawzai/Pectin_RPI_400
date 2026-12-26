//! Phase 2A: run ARMv8.1 LSE atomics (and LDAPR) on a core that does not have them.
//!
//! An unimplemented instruction raises an exception to EL1, not EL2, so the hypervisor cannot
//! trap it directly. Instead it plants an `hvc` at the start of the guest's synchronous exception
//! vectors (the originals move one instruction further, branches fixed up). Every synchronous
//! exception then passes through EL2 first: an undefined LSE instruction is emulated and the guest
//! never sees it; everything else resumes in the guest's own handler, one instruction later.
use crate::{mrs, msr, println, Frame};
use core::arch::asm;
use core::ptr::{read_volatile, write_volatile};
use core::sync::atomic::{AtomicU16, AtomicU32, AtomicU64, AtomicU8, Ordering::SeqCst};

const SLOTS: [u64; 3] = [0x000, 0x200, 0x400]; // current EL SP0, current EL SPx, lower EL A64
const MAXTABLES: usize = 4;

#[derive(Clone, Copy)]
struct Table { va: u64, pa: u64, ok: bool }
static mut TABLES: [Table; MAXTABLES] = [Table { va: 0, pa: 0, ok: false }; MAXTABLES];
static mut EMULATED: u64 = 0;
static mut FORWARDED: u64 = 0;

static mut TAB: u64 = 0;
static mut TABN: u64 = 0;
static mut SITE_HITS: u64 = 0;
pub fn set_table(addr: u64, n: u64) { unsafe { TAB = addr; TABN = n } }
pub fn site_hits() -> u64 { unsafe { SITE_HITS } }
pub fn emulated() -> u64 { unsafe { EMULATED } }
pub fn forwarded() -> u64 { unsafe { FORWARDED } }
pub fn real_lse() -> bool { (mrs!("id_aa64isar0_el1") >> 20) & 0xf >= 2 }

fn stub(slot: u64) -> u32 { 0xd400_0002 | (((0xe000 + slot as u32) & 0xffff) << 5) }

fn sext(v: u32, bits: u32) -> i64 { (((v as u64) << (64 - bits)) as i64) >> (64 - bits) }

/// Move instruction `idx` of a vector slot one place later, keeping what it points at.
fn reloc(ins: u32, idx: i64) -> u32 {
    // Targets inside the slot move with it; targets outside stay where they are.
    let adj = |imm: i64| if (0..32).contains(&(idx + imm)) { imm } else { imm - 1 };
    if ins & 0x7c00_0000 == 0x1400_0000 {
        // B / BL
        let imm = sext(ins & 0x03ff_ffff, 26);
        return (ins & 0xfc00_0000) | (adj(imm) as u32 & 0x03ff_ffff);
    }
    if ins & 0xff00_0010 == 0x5400_0000 || ins & 0x7e00_0000 == 0x3400_0000 || ins & 0x3b00_0000 == 0x1800_0000 {
        // B.cond, CBZ/CBNZ, LDR/PRFM (literal): imm19 in bits 23:5
        let imm = sext((ins >> 5) & 0x7ffff, 19);
        return (ins & !(0x7ffff << 5)) | ((adj(imm) as u32 & 0x7ffff) << 5);
    }
    if ins & 0x7e00_0000 == 0x3600_0000 {
        // TBZ / TBNZ: imm14 in bits 18:5
        let imm = sext((ins >> 5) & 0x3fff, 14);
        return (ins & !(0x3fff << 5)) | ((adj(imm) as u32 & 0x3fff) << 5);
    }
    if ins & 0x9f00_0000 == 0x1000_0000 {
        // ADR (bytes): immlo 30:29, immhi 23:5
        let imm = sext(((ins >> 29) & 3) | (((ins >> 5) & 0x7ffff) << 2), 21);
        let t = if (0..128).contains(&(idx * 4 + imm)) { imm } else { imm - 4 };
        let u = t as u32 & 0x1f_ffff;
        return (ins & !((3 << 29) | (0x7ffff << 5))) | ((u & 3) << 29) | ((u >> 2) << 5);
    }
    ins // ADRP stays in the same page; everything else does not depend on where it sits
}

fn rd32(pa: u64) -> u32 { unsafe { read_volatile(pa as *const u32) } }

fn install(va: u64, pa: u64) -> bool {
    for s in SLOTS {
        let base = pa + s;
        if rd32(base) == stub(s) { continue; }
        // The last word of a slot is padding (zero or a NOP) in any sane vector table.
        if !matches!(rd32(base + 31 * 4), 0 | 0xd503_201f) {
            println!("HV: vector slot {:#x} is full, not patched", s);
            return false;
        }
        for i in (0..31).rev() {
            let w = reloc(rd32(base + i * 4), i as i64);
            unsafe { write_volatile((base + (i + 1) * 4) as *mut u32, w) };
        }
        unsafe { write_volatile(base as *mut u32, stub(s)) };
        let mut a = base & !63;
        while a < base + 0x80 {
            unsafe { asm!("dc cvau, {}", in(reg) a) };
            a += 64;
        }
    }
    unsafe { asm!("dsb ish", "ic ialluis", "dsb ish", "isb") };
    println!("HV: exception vectors at {:#x} patched for LSE emulation", va);
    true
}

/// Called on every trap: make sure this core's vector table carries the stubs.
pub fn check() {
    let vbar = mrs!("vbar_el1");
    if vbar == 0 { return; }
    unsafe {
        for t in TABLES.iter() {
            if t.va == vbar {
                // Self-heal if the guest rewrote its vectors.
                if t.ok && rd32(t.pa + 0x200) != stub(0x200) { install(t.va, t.pa); }
                return;
            }
        }
        let Some(pa) = crate::translate_opt(vbar, 0) else { return };
        if let Some(t) = TABLES.iter_mut().find(|t| t.va == 0) {
            let ok = install(vbar, pa);
            *t = Table { va: vbar, pa, ok }; // (kept even if it failed: do not retry on every trap)
        }
    }
}

// ---- emulation -------------------------------------------------------------------------

fn getx(f: &Frame, n: u32) -> u64 { if n == 31 { 0 } else { f.x[n as usize] } }
fn setx(f: &mut Frame, n: u32, v: u64) { if n != 31 { f.x[n as usize] = v } }

fn apply(op: u32, size: u32, old: u64, v: u64) -> u64 {
    let bits = 8u32 << size;
    let mask = if size == 3 { !0 } else { (1u64 << bits) - 1 };
    let sx = |x: u64| ((x << (64 - bits)) as i64) >> (64 - bits);
    let (o, v) = (old & mask, v & mask);
    (match op {
        0 => o.wrapping_add(v),
        1 => o & !v,
        2 => o ^ v,
        3 => o | v,
        4 => if sx(o) >= sx(v) { o } else { v },
        5 => if sx(o) <= sx(v) { o } else { v },
        6 => o.max(v),
        7 => o.min(v),
        _ => v, // SWP
    }) & mask
}

macro_rules! sized {
    ($size:expr, $p:expr, |$a:ident, $t:ident| $body:expr) => {
        match $size {
            0 => { type $t = u8; let $a = unsafe { AtomicU8::from_ptr($p as *mut u8) }; ($body) as u64 }
            1 => { type $t = u16; let $a = unsafe { AtomicU16::from_ptr($p as *mut u16) }; ($body) as u64 }
            2 => { type $t = u32; let $a = unsafe { AtomicU32::from_ptr($p as *mut u32) }; ($body) as u64 }
            _ => { type $t = u64; let $a = unsafe { AtomicU64::from_ptr($p as *mut u64) }; ($body) as u64 }
        }
    };
}

unsafe fn casp128(p: u64, e0: u64, e1: u64, n0: u64, n1: u64) -> (u64, u64) {
    let (o0, o1): (u64, u64);
    asm!(
        "2: ldaxp {o0}, {o1}, [{p}]",
        "cmp {o0}, {e0}",
        "ccmp {o1}, {e1}, #0, eq",
        "b.ne 3f",
        "stlxp {s:w}, {n0}, {n1}, [{p}]",
        "cbnz {s:w}, 2b",
        "b 4f",
        "3: clrex",
        "4:",
        p = in(reg) p, e0 = in(reg) e0, e1 = in(reg) e1, n0 = in(reg) n0, n1 = in(reg) n1,
        o0 = out(reg) o0, o1 = out(reg) o1, s = out(reg) _,
        options(nostack));
    (o0, o1)
}

/// Emulate the instruction the guest faulted on, if it is one we know. Returns false otherwise.
fn emulate(f: &mut Frame, elr: u64, spsr: u64) -> bool {
    let el0 = spsr & 0xf == 0;
    let Some(ipa) = crate::translate_opt(elr, if el0 { 2 } else { 0 }) else { return false };
    exec(f, rd32(ipa), elr, spsr)
}

fn set_base(f: &mut Frame, rn: u32, v: u64, spsr: u64) {
    if rn != 31 { f.x[rn as usize] = v } else if spsr & 0xf == 5 { msr!("sp_el1", v) } else { msr!("sp_el0", v) }
}

/// Execute one instruction word (already fetched) on behalf of the guest.
fn exec(f: &mut Frame, ins: u32, elr: u64, spsr: u64) -> bool {
    let el0 = spsr & 0xf == 0;
    let size = ins >> 30;
    let rn = (ins >> 5) & 31;
    let rt = ins & 31;
    let rs = (ins >> 16) & 31;
    // What kind of instruction is it?
    let amo = ins & 0x3f20_0c00 == 0x3820_0000;
    let o3 = (ins >> 15) & 1;
    let opc = (ins >> 12) & 7;
    let cas = ins & 0x3fa0_7c00 == 0x08a0_7c00;
    let casp = ins & 0xbfa0_7c00 == 0x0820_7c00;
    let ldapr = amo && o3 == 1 && opc == 4 && rs == 31 && (ins >> 22) & 3 == 2;
    let swp = amo && o3 == 1 && opc == 0;
    let rmw = amo && o3 == 0;
    // ARMv8.4 RCpc-imm: LDAPUR/LDAPURS*/STLUR (opc 0 = store). ARMv8.3 LDRAA/LDRAB (identity PAC: no check).
    let ldapur = ins & 0x3f20_0c00 == 0x1900_0000;
    let uopc = (ins >> 22) & 3;
    let ldra = ins & 0xff20_0400 == 0xf820_0400;
    if !(rmw || swp || ldapr || cas || casp || ldapur || ldra) { return false; }

    let off: i64 = if ldapur {
        sext((ins >> 12) & 0x1ff, 9)
    } else if ldra {
        sext((((ins >> 22) & 1) << 9) | ((ins >> 12) & 0x1ff), 10) * 8
    } else { 0 };
    let base = if rn != 31 { f.x[rn as usize] } else if spsr & 0xf == 5 { mrs!("sp_el1") } else { mrs!("sp_el0") };
    let va = base.wrapping_add(off as u64);
    let write = !(ldapr || ldra || (ldapur && uopc != 0));
    let Some(pa) = crate::translate_opt(va, (if el0 { 2 } else { 0 }) + write as u64) else {
        println!("HV: LSE emulation: address {:#x} does not translate (pc {:#x})", base, elr);
        crate::off()
    };
    let bytes = if ldra { 8 } else if casp { 8u64 << (size & 1) } else { 1u64 << size };
    if pa & (bytes - 1) != 0 {
        println!("HV: LSE emulation: misaligned atomic at {:#x} (pc {:#x})", base, elr);
        crate::off()
    }

    if ldra {
        let v = unsafe { AtomicU64::from_ptr(pa as *mut u64) }.load(SeqCst);
        setx(f, rt, v);
        if (ins >> 11) & 1 == 1 { set_base(f, rn, va, spsr); }
    } else if ldapur {
        if uopc == 0 {
            let v = getx(f, rt);
            unsafe {
                match size {
                    0 => AtomicU8::from_ptr(pa as *mut u8).store(v as u8, SeqCst),
                    1 => AtomicU16::from_ptr(pa as *mut u16).store(v as u16, SeqCst),
                    2 => AtomicU32::from_ptr(pa as *mut u32).store(v as u32, SeqCst),
                    _ => AtomicU64::from_ptr(pa as *mut u64).store(v, SeqCst),
                }
            }
        } else {
            let v = sized!(size, pa, |a, T| a.load(SeqCst));
            let bits = 8u32 << size;
            let sx = if size == 3 { v } else { (((v << (64 - bits)) as i64) >> (64 - bits)) as u64 };
            setx(f, rt, match uopc { 1 => v, 2 => sx, _ => sx & 0xffff_ffff });
        }
    } else if ldapr {
        let v = sized!(size, pa, |a, T| a.load(SeqCst));
        setx(f, rt, v);
    } else if rmw || swp {
        let op = if swp { 8 } else { opc };
        let v = getx(f, rs);
        let old = sized!(size, pa, |a, T| a.fetch_update(SeqCst, SeqCst, |o| Some(apply(op, size, o as u64, v) as T)).unwrap());
        setx(f, rt, old);
    } else if cas {
        let bits = 8u32 << size;
        let mask = if size == 3 { !0 } else { (1u64 << bits) - 1 };
        let (e, n) = (getx(f, rs) & mask, getx(f, rt) & mask);
        let old = sized!(size, pa, |a, T| match a.compare_exchange(e as T, n as T, SeqCst, SeqCst) { Ok(o) => o, Err(o) => o });
        setx(f, rs, old);
    } else {
        // CASP: Rs, Rs+1 compared, Rt, Rt+1 stored; both pairs even-numbered.
        if rs & 1 != 0 || rt & 1 != 0 { return false; }
        let (e0, e1, n0, n1) = (getx(f, rs), getx(f, rs + 1), getx(f, rt), getx(f, rt + 1));
        if size & 1 == 0 {
            let e = (e0 & 0xffff_ffff) | (e1 << 32);
            let n = (n0 & 0xffff_ffff) | (n1 << 32);
            let a = unsafe { AtomicU64::from_ptr(pa as *mut u64) };
            let old = match a.compare_exchange(e, n, SeqCst, SeqCst) { Ok(o) => o, Err(o) => o };
            setx(f, rs, old & 0xffff_ffff);
            setx(f, rs + 1, old >> 32);
        } else {
            let (o0, o1) = unsafe { casp128(pa, e0, e1, n0, n1) };
            setx(f, rs, o0);
            setx(f, rs + 1, o1);
        }
    }
    true
}

/// An `hvc` from one of our vector stubs. The guest has just taken a synchronous exception to
/// its own vectors; ESR_EL1/ELR_EL1/SPSR_EL1 already describe it.
pub fn trap(f: &mut Frame) {
    let esr1 = mrs!("esr_el1");
    if esr1 >> 26 == 0 {
        let elr1 = mrs!("elr_el1");
        let spsr1 = mrs!("spsr_el1");
        if emulate(f, elr1, spsr1) {
            msr!("elr_el2", elr1 + 4);
            msr!("spsr_el2", spsr1);
            unsafe { EMULATED += 1 };
            return;
        }
    }
    // Not ours: carry on into the guest's own handler (ELR_EL2 already points at it).
    unsafe { FORWARDED += 1 };
}

/// `hvc #(0x1000 + idx)` planted by tools/a72_xlate.py in place of an instruction this CPU lacks;
/// the original word is in the sidecar table. HVC returns to the next instruction by itself.
pub fn site(f: &mut Frame, imm: u64) {
    unsafe {
        let idx = imm - 0x1000;
        if TAB == 0 || idx >= TABN {
            println!("HV: hvc site {:#x} but no such table entry (table {:#x}, n {})", imm, TAB, TABN);
            crate::off()
        }
        let ins = rd32(TAB + idx * 4);
        let spsr = mrs!("spsr_el2");
        let elr = mrs!("elr_el2").wrapping_sub(4);
        if !exec(f, ins, elr, spsr) {
            println!("HV: hvc site {:#x}: cannot emulate {:#010x} at {:#x}", imm, ins, elr);
            crate::off()
        }
        SITE_HITS += 1;
    }
}

use crate::plat::RAM;
use crate::{mrs, msr, println, stats};
use core::arch::asm;
use core::ptr::{addr_of_mut, read_volatile, write_volatile};

#[repr(C, align(4096))]
#[derive(Clone, Copy)]
struct Table([u64; 512]);
const EMPTY: Table = Table([0; 512]);

const HV_END: u64 = RAM + 0x40_0000;
const S2_MB: usize = 128;
const POOL: usize = 512;
/// How many guest TTBR0 address spaces we keep shadowed at once.
const NLOW: usize = 6;

static mut EL2_L1: Table = EMPTY;
static mut S2_L1: Table = EMPTY;
static mut S2_L2: Table = EMPTY;
static mut S2_L3: [Table; S2_MB / 2] = [EMPTY; S2_MB / 2];
static mut SHADOW: [Table; POOL] = [EMPTY; POOL];
static mut USED: usize = 0;
static mut FREE: [u16; POOL] = [0; POOL];
static mut NFREE: usize = 0;

/// Guest table pages we are shadowing: (table address, level, first VA).
#[derive(Clone, Copy)]
struct Tracked { pa: u64, level: u32, va: u64, root: u8 }
const MAXTRACK: usize = 2048;
static mut TRACKED: [Tracked; MAXTRACK] = [Tracked { pa: 0, level: 0, va: 0, root: 0 }; MAXTRACK];
static mut NTRACKED: usize = 0;
// Shadow roots. Root 0 is the TTBR1 (upper) space; roots 1..=NLOW are a cache of
// TTBR0 (lower) spaces, keyed by the guest's TTBR0 table address (the ASID is not part of the key).
static mut ROOTS: [u64; NLOW + 1] = [0; NLOW + 1];
static mut KEYS: [u64; NLOW + 1] = [0; NLOW + 1];
static mut STAMP: [u64; NLOW + 1] = [0; NLOW + 1];
static mut CLOCK: u64 = 0;
static mut ACTIVE: [usize; NCORES] = [0; NCORES];  // the cached root each CPU is using now (0 = none)
// The TCR and TTBR1 the shadow tables were built for; every core must agree with them.
static mut CFG_TCR: u64 = 0;
static mut CFG_TTBR1: u64 = 0;
static mut UNTRACKED_STORES: u64 = 0;
static mut NULLROOT: u64 = 0;     // empty table used when TTBR0 walks are off
static mut HITS: u64 = 0;
static mut MISSES: u64 = 0;
static mut EVICTS: u64 = 0;

pub const NCORES: usize = 4;
pub struct VRegs { pub sctlr: u64, pub ttbr0: u64, pub ttbr1: u64, pub tcr: u64 }
const VR0: VRegs = VRegs { sctlr: 0x30d0_0800, ttbr0: 0, ttbr1: 0, tcr: 0 };
static mut VREGS: [VRegs; NCORES] = [VR0; NCORES];
/// This CPU's number (Aff0 of MPIDR).
pub fn core() -> usize { (mrs!("mpidr_el1") & 3) as usize }
/// The guest-visible translation registers of the core we are running on.
pub fn vregs() -> &'static mut VRegs { unsafe { &mut (*addr_of_mut!(VREGS))[core()] } }
fn vregs_of(c: usize) -> &'static mut VRegs { unsafe { &mut (*addr_of_mut!(VREGS))[c] } }

const ADDR: u64 = 0x0000_ffff_ffff_f000;
const ADDR16: u64 = 0x0000_ffff_ffff_c000;

pub fn init_el2_and_stage2() {
    unsafe {
        // EL2 identity map: device below 1 GiB, cacheable normal RAM above.
        el2_map();
        // Stage 2: identity, guest RAM only. The hypervisor stays unmapped.
        S2_L1.0[(RAM >> 30) as usize] = addr_of_mut!(S2_L2) as u64 | 3;
        for i in 0..S2_MB / 2 {
            S2_L2.0[i] = addr_of_mut!(S2_L3[i]) as u64 | 3;
            for j in 0..512 {
                let pa = RAM + ((i as u64) << 21) + ((j as u64) << 12);
                if pa >= HV_END { s2_set(pa, true); }
            }
        }
        // The guest's table walker must be able to read the shadow tables.
        let base = addr_of_mut!(SHADOW) as u64;
        for k in 0..POOL { s2_set(base + (k as u64) * 4096, false); }
    }
    enable_el2_and_stage2();
}

/// Per core: turn on the EL2 MMU and stage 2 (the tables are shared and already built).
pub fn enable_el2_and_stage2() {
    unsafe {
        msr!("mair_el2", 0xff00u64);
        msr!("tcr_el2", (1u64 << 31) | (1 << 23) | 32 | (1 << 8) | (1 << 10) | (3 << 12));
        msr!("ttbr0_el2", addr_of_mut!(EL2_L1) as u64);
        asm!("dsb sy", "tlbi alle2", "dsb sy", "isb");
        msr!("sctlr_el2", 0x30c5_0830u64 | 1 | (1 << 2) | (1 << 12));
        asm!("isb");
        msr!("vtcr_el2", (1u64 << 31) | 32 | (1 << 6) | (1 << 8) | (1 << 10) | (3 << 12));
        msr!("vttbr_el2", addr_of_mut!(S2_L1) as u64);
        asm!("dsb sy", "tlbi alle1", "dsb sy", "isb");
    }
}

/// EL2 identity map: cacheable RAM plus the peripherals.
unsafe fn el2_map() {
    const DEV: u64 = 1 | (1 << 10);
    const MEM: u64 = 1 | (1 << 10) | (3 << 8) | (1 << 2);
    #[cfg(not(any(feature = "pi3", feature = "pi4")))]
    { EL2_L1.0[0] = DEV; EL2_L1.0[1] = RAM | MEM; }
    #[cfg(feature = "pi4")]
    { EL2_L1.0[0] = MEM; EL2_L1.0[3] = 0xc000_0000 | DEV; }
    #[cfg(feature = "pi3")]
    {
        static mut L2: Table = EMPTY;
        for i in 0..512u64 {
            let pa = i << 21;
            L2.0[i as usize] = pa | if pa < crate::plat::PERIPH { MEM } else { DEV };
        }
        EL2_L1.0[0] = addr_of_mut!(L2) as u64 | 3;
    }
}

fn s2_set(pa: u64, writable: bool) {
    let i = ((pa - RAM) >> 21) as usize;
    let j = ((pa >> 12) & 511) as usize;
    let ap: u64 = if writable { 3 } else { 1 };
    unsafe { write_volatile(&mut S2_L3[i].0[j], pa | 3 | (0xf << 2) | (ap << 6) | (3 << 8) | (1 << 10)) }
}

pub fn flush_guest_tlb() {
    unsafe { asm!("dsb ishst", "tlbi vmalls12e1is", "dsb ish", "isb") }
}

fn alloc() -> u64 {
    unsafe {
        let k = if NFREE > 0 {
            NFREE -= 1;
            FREE[NFREE] as usize
        } else if USED < POOL {
            USED += 1;
            USED - 1
        } else if let Some(s) = lru_victim() {
            // Out of tables: give up the least recently used inactive address space.
            evict(s);
            return alloc();
        } else {
            println!("HV: shadow pool exhausted");
            crate::off()
        };
        SHADOW[k] = EMPTY;
        addr_of_mut!(SHADOW[k]) as u64
    }
}

/// Give a shadow table, and every table below it, back to the pool.
/// `level` is the level of the table being released.
fn release(pa: u64, level: u32) {
    if level < 3 {
        for i in 0..512u64 {
            let d = unsafe { read_volatile((pa + i * 8) as *const u64) };
            if d & 3 == 3 { release(d & ADDR, level + 1); }
        }
    }
    unsafe {
        let k = ((pa - addr_of_mut!(SHADOW) as u64) / 4096) as u16;
        FREE[NFREE] = k;
        NFREE += 1;
    }
}

fn va_bits(upper: bool) -> u32 {
    let t = vregs().tcr;
    64 - ((if upper { t >> 16 } else { t }) & 0x3f) as u32
}

/// First level of a 4 KiB-granule walk that covers `bits` of address.
fn start4(bits: u32) -> u32 { 4 - (bits - 12).div_ceil(9) }

/// Set one 4 KiB-granule leaf at `level` (2 = 2 MiB block, 3 = page) in shadow root `root`.
fn map4k(root: u8, va: u64, desc: u64, level: u32) {
    let bits = va_bits(root == 0);
    let start = start4(bits);
    let mut table = unsafe { ROOTS[root as usize] };
    for l in start..level {
        let shift = 39 - 9 * l;
        let mask = if l == start { (1u64 << (bits - shift)) - 1 } else { 511 };
        let e = (table as *mut u64).wrapping_add(((va >> shift) & mask) as usize);
        unsafe {
            let mut d = read_volatile(e);
            if d & 3 != 3 {
                if desc == 0 { write_volatile(e, 0); return; }
                let t = alloc();
                // alloc() may have evicted something, but never the root being edited.
                d = t | 3;
                write_volatile(e, d);
            }
            table = d & ADDR;
        }
    }
    let shift = 39 - 9 * level;
    let e = (table as *mut u64).wrapping_add(((va >> shift) & 511) as usize);
    unsafe {
        let old = read_volatile(e);
        if level < 3 && old & 3 == 3 { release(old & ADDR, level + 1); }
        write_volatile(e, desc)
    }
}

/// Mirror one 16 KiB-granule descriptor into the shadow tables.
fn mirror(root: u8, level: u32, va: u64, d: u64) {
    let attrs = d & (0xfffu64 << 2 & 0xffc) | d & 0xffe0_0000_0000_0000; // drops the contiguous bit
    if level == 3 {
        for i in 0..4 {
            let off = i * 0x1000;
            let leaf = if d & 3 == 3 { ((d & ADDR16) + off) | attrs | 3 } else { 0 };
            map4k(root, va + off, leaf, 3);
        }
    } else if d & 3 == 3 {
        track(d & ADDR16, level + 1, va, root);
    } else if level == 2 && d & 3 == 1 {
        // A 32 MiB block is sixteen 2 MiB blocks.
        for i in 0..16u64 {
            let off = i << 21;
            map4k(root, va + off, ((d & ADDR & !0x1ff_ffff) + off) | attrs | 1, 2);
        }
    }
}

fn entry_shift(level: u32) -> u32 { 47 - 11 * level }

fn track(pa: u64, level: u32, va: u64, root: u8) {
    unsafe {
        if NTRACKED == TRACKED.len() || pa < HV_END || pa >= RAM + ((S2_MB as u64) << 20) {
            println!("HV: cannot track guest table at {:#x}", pa);
            crate::off()
        }
        TRACKED[NTRACKED] = Tracked { pa, level, va, root };
        NTRACKED += 1;
    }
    for i in 0..4 { s2_set(pa + i * 0x1000, false); }
    let bits = va_bits(root == 0);
    let top = level == start16(bits);
    let count = if top { 1u64 << (bits - entry_shift(level)) } else { 2048 };
    for i in 0..count {
        let d = unsafe { read_volatile((pa + i * 8) as *const u64) };
        if d & 1 != 0 { mirror(root, level, va + (i << entry_shift(level)), d); }
    }
}

fn start16(bits: u32) -> u32 { 4 - (bits - 14).div_ceil(11) }

/// Throw everything away and shadow the guest's current tables from scratch.
fn rebuild() {
    let v = vregs();
    stats().rebuilds += 1;
    unsafe {
        for i in 0..NTRACKED { for k in 0..4 { s2_set(TRACKED[i].pa + k * 0x1000, true); } }
        NTRACKED = 0;
        USED = 0;
        NFREE = 0;
        ROOTS = [0; NLOW + 1];
        KEYS = [0; NLOW + 1];
        ACTIVE = [0; NCORES];
        CFG_TCR = v.tcr;
        CFG_TTBR1 = v.ttbr1 & ADDR16;
        ROOTS[0] = alloc();
        NULLROOT = alloc();
    }
    if v.tcr & (1 << 23) == 0 && v.ttbr1 & ADDR16 != 0 {
        let bits = va_bits(true);
        track(v.ttbr1 & ADDR16, start16(bits), !0u64 << bits, 0);
    }
    select_low();
}

/// Pick (or build) the shadow root for the guest's current TTBR0. Returns true if new
/// guest table pages were write-protected, which needs a TLB flush.
fn select_low() -> bool {
    let v = vregs();
    let c = core();
    let key = v.ttbr0 & ADDR16;
    unsafe {
        if v.tcr & (1 << 7) != 0 || key == 0 { ACTIVE[c] = 0; return false; }
        CLOCK += 1;
        for s in 1..=NLOW {
            if ROOTS[s] != 0 && KEYS[s] == key {
                ACTIVE[c] = s;
                STAMP[s] = CLOCK;
                HITS += 1;
                return false;
            }
        }
        MISSES += 1;
        let free = (1..=NLOW).find(|&s| ROOTS[s] == 0);
        let s = match free {
            Some(s) => s,
            None => {
                // Another core may be running on a cached space: that one stays.
                let Some(s) = (1..=NLOW).filter(|&s| ROOTS[s] != 0 && !used_by_other(s, c)).min_by_key(|&s| STAMP[s]) else {
                    println!("HV: every cached TTBR0 space is in use by another core");
                    crate::off()
                };
                evict(s);
                s
            }
        };
        ROOTS[s] = alloc();
        KEYS[s] = key;
        STAMP[s] = CLOCK;
        ACTIVE[c] = s;
        let bits = va_bits(false);
        track(key, start16(bits), 0, s as u8);
    }
    true
}

/// Least recently used cached address space that is not in use right now.
fn lru_victim() -> Option<usize> {
    unsafe {
        (1..=NLOW).filter(|&s| ROOTS[s] != 0 && !in_use(s)).min_by_key(|&s| STAMP[s])
    }
}
/// Is cached space `s` the one some core is running on?
fn in_use(s: usize) -> bool { unsafe { ACTIVE.iter().any(|&a| a == s) } }
fn used_by_other(s: usize, me: usize) -> bool { unsafe { (0..NCORES).any(|c| c != me && ACTIVE[c] == s) } }

/// Forget one cached TTBR0 address space: unprotect its guest tables, free its shadow tables.
fn evict(s: usize) {
    unsafe {
        let key = KEYS[s];
        let root = ROOTS[s];
        // Mark it gone first, so a nested alloc() cannot pick it again.
        ROOTS[s] = 0;
        KEYS[s] = 0;
        for a in ACTIVE.iter_mut() { if *a == s { *a = 0; } }
        EVICTS += 1;
        untrack(key, 0, s as u8);
        release(root, start4(va_bits(false)));
    }
    // Walk caches may still point at the tables we just freed.
    flush_guest_tlb();
}

/// Does any other core have the guest MMU on?
fn others_on(me: usize) -> bool {
    (0..NCORES).any(|c| c != me && vregs_of(c).sctlr & 1 != 0)
}

/// Recompute the real EL1 translation registers from the guest's view
/// (the guest wrote SCTLR, TTBR1 or TCR).
pub fn apply() {
    let v = vregs();
    let c = core();
    let dc = if v.sctlr & 1 == 0 { 1u64 << 12 } else { 0 };
    msr!("hcr_el2", (mrs!("hcr_el2") & !(1 << 12)) | dc);
    if v.sctlr & 1 == 0 {
        unsafe { ACTIVE[c] = 0; }
        msr!("sctlr_el1", v.sctlr);
    } else {
        if others_on(c) {
            // Another core already runs on the shadow tables: they are shared, so this core
            // must use the same TCR and TTBR1. TTBR0 may differ (per-core or per-process).
            if unsafe { v.tcr != CFG_TCR || v.ttbr1 & ADDR16 != CFG_TTBR1 } {
                println!("HV: core {} wants a different TCR/TTBR1 than the cores already running", c);
                crate::off()
            }
            select_low();
        } else {
            rebuild();
        }
        unsafe {
            // Same TCR, with TG0 = 4K (00) and TG1 = 4K (10).
            let tcr = (v.tcr & !((3u64 << 14) | (3 << 30))) | (2 << 30);
            msr!("tcr_el1", tcr);
            msr!("ttbr0_el1", low_root() | (v.ttbr0 & 0xffff_0000_0000_0000));
            msr!("ttbr1_el1", ROOTS[0] | (v.ttbr1 & 0xffff_0000_0000_0000));
        }
        msr!("sctlr_el1", v.sctlr);
    }
    flush_guest_tlb();
    let _ = mrs!("sctlr_el1");
}

fn low_root() -> u64 {
    unsafe { let a = ACTIVE[core()]; if a != 0 { ROOTS[a] } else { NULLROOT } }
}

/// The guest wrote TTBR0 (a context switch). Normally this is just a pointer swap.
pub fn apply_ttbr0() {
    let v = vregs();
    if v.sctlr & 1 == 0 { return; }
    let flush = select_low();
    msr!("ttbr0_el1", low_root() | (v.ttbr0 & 0xffff_0000_0000_0000));
    if flush { flush_guest_tlb(); } else { unsafe { asm!("isb") } }
}

/// Clear the shadow entries that cover one guest entry of `level` at `va`.
fn unmap_range(root: u8, level: u32, va: u64) {
    // 16K entry sizes are 16 KiB, 32 MiB and 64 GiB; the 4K shadow has 4 KiB, 2 MiB, 1 GiB.
    let (sl, n) = match level {
        3 => (3, 4u64),
        2 => (2, 16),
        1 => (1, 64),
        _ => { println!("HV: cannot unmap level {}", level); crate::off() }
    };
    let step = 1u64 << (39 - 9 * sl);
    for i in 0..n { map4k(root, va + i * step, 0, sl); }
}

fn entries(t: &Tracked) -> u64 {
    let bits = va_bits(t.root == 0);
    if t.level == start16(bits) { 1u64 << (bits - entry_shift(t.level)) } else { 2048 }
}

/// Stop tracking one mount of a guest table, and everything mounted below it.
fn untrack(pa: u64, va: u64, root: u8) {
    let found = unsafe { TRACKED[..NTRACKED].iter().position(|t| t.pa == pa && t.va == va && t.root == root) };
    let Some(i) = found else { return };
    let t = unsafe { TRACKED[i] };
    unsafe { NTRACKED -= 1; TRACKED[i] = TRACKED[NTRACKED]; }
    // Only open the page for writing when no other parent still mounts it.
    if !unsafe { TRACKED[..NTRACKED].iter().any(|x| x.pa == pa) } {
        for k in 0..4 { s2_set(pa + k * 0x1000, true); }
    }
    if t.level < 3 {
        for i in 0..entries(&t) {
            let d = unsafe { read_volatile((pa + i * 8) as *const u64) };
            if d & 3 == 3 { untrack(d & ADDR16, t.va + (i << entry_shift(t.level)), t.root); }
        }
    }
}

pub fn guest_table_store(ipa: u64, value: u64) {
    let page = ipa & !0x3fff;
    let old = unsafe { read_volatile(ipa as *const u64) };
    // One guest table page can hang under several parents (shared kernel tables, several
    // cached address spaces).
    let mut mounts = [Tracked { pa: 0, level: 0, va: 0, root: 0 }; 16];
    let mut n = 0;
    unsafe {
        for t in TRACKED[..NTRACKED].iter() {
            if t.pa == page && n < 16 { mounts[n] = *t; n += 1; }
        }
    }
    if n == 0 {
        // Another core got there first and stopped tracking this page while we waited for the
        // lock: it is an ordinary page again, so just do the store.
        unsafe { write_volatile(ipa as *mut u64, value); UNTRACKED_STORES += 1; }
        return;
    }
    // An address space the CPU is not using is only a cache. If the guest edits (or frees and
    // reuses) one of its tables, just drop that address space; it is rebuilt if it comes back.
    // This must happen before the store, while the old tables are still readable.
    let mut dropped = false;
    for t in &mounts[..n] {
        let r = t.root as usize;
        if r != 0 && !in_use(r) && unsafe { ROOTS[r] } != 0 {
            evict(r);
            dropped = true;
        }
    }
    unsafe { write_volatile(ipa as *mut u64, value) };
    let mut structural = dropped;
    for t in &mounts[..n] {
        let r = t.root as usize;
        if r != 0 && !in_use(r) { continue; }
        let va = t.va + (((ipa - page) / 8) << entry_shift(t.level));
        let is_table = |d: u64| t.level < 3 && d & 3 == 3;
        if old & 1 != 0 {
            if is_table(old) { untrack(old & ADDR16, va, t.root); }
            unmap_range(t.root, t.level, va);
        }
        if value & 1 != 0 { mirror(t.root, t.level, va, value); }
        structural |= is_table(old) || is_table(value);
    }
    // Leaf edits rely on the guest's own TLB invalidation (the architecture requires it).
    // Adding or removing a table also changes stage 2 and the walk caches: flush everything.
    if structural { flush_guest_tlb(); } else { unsafe { asm!("dsb ishst") } }
}

// ---- Consistency check: the shadow tables must say exactly what the guest tables say ----
const ATTR: u64 = 0xffc | 0xffe0_0000_0000_0000;
static mut VCHECKS: u64 = 0;
static mut VBAD: u64 = 0;
static mut VBAD_TOTAL: u64 = 0;
static mut VRUNS: u64 = 0;

fn rd(a: u64) -> u64 { unsafe { read_volatile(a as *const u64) } }

/// What the guest's own 16 KiB tables say about `va` in the space rooted at `ttbr`.
fn guest_leaf(upper: bool, ttbr: u64, va: u64) -> Option<(u64, u64)> {
    let bits = va_bits(upper);
    let top = start16(bits);
    let mut table = ttbr & ADDR16;
    let mut level = top;
    loop {
        let shift = entry_shift(level);
        let mask = if level == top { (1u64 << (bits - shift)) - 1 } else { 2047 };
        let d = rd(table + ((va >> shift) & mask) * 8);
        if d & 1 == 0 { return None; }
        if level < 3 && d & 3 == 3 { table = d & ADDR16; level += 1; continue; }
        if level == 3 && d & 3 == 3 { return Some(((d & ADDR16) | (va & 0x3fff), d & ATTR)); }
        if level == 2 && d & 3 == 1 { return Some(((d & 0x0000_ffff_fe00_0000) | (va & 0x1ff_ffff), d & ATTR)); }
        return None;
    }
}

/// What the 4 KiB shadow tables say about the same address.
fn shadow_leaf(root: usize, va: u64) -> Option<(u64, u64)> {
    let bits = va_bits(root == 0);
    let start = start4(bits);
    let mut table = unsafe { ROOTS[root] };
    let mut level = start;
    loop {
        let shift = 39 - 9 * level;
        let mask = if level == start { (1u64 << (bits - shift)) - 1 } else { 511 };
        let d = rd(table + ((va >> shift) & mask) * 8);
        if d & 1 == 0 { return None; }
        if level < 3 && d & 3 == 3 { table = d & ADDR; level += 1; continue; }
        if level == 3 && d & 3 == 3 { return Some(((d & ADDR) | (va & 0xfff), d & ATTR)); }
        if level == 2 && d & 3 == 1 { return Some(((d & 0x0000_ffff_ffe0_0000) | (va & 0x1f_ffff), d & ATTR)); }
        return None;
    }
}

fn check_page(root: usize, ttbr: u64, va: u64) {
    unsafe { VCHECKS += 1; }
    let g = guest_leaf(root == 0, ttbr, va);
    let s = shadow_leaf(root, va);
    if g != s {
        unsafe {
            VBAD += 1;
            if VBAD_TOTAL + VBAD <= 5 {
                println!("HV: MISMATCH root={} va={:#x} guest={:x?} shadow={:x?}", root, va, g, s);
            }
        }
    }
}

fn walk_guest(root: usize, ttbr: u64, level: u32, table: u64, base: u64, n: u64) {
    let shift = entry_shift(level);
    for i in 0..n {
        let d = rd(table + i * 8);
        let va = base.wrapping_add(i << shift);
        if level < 3 && d & 3 == 3 {
            walk_guest(root, ttbr, level + 1, d & ADDR16, va, 2048);
        } else if level == 3 || d & 1 == 0 && level == 3 {
            for p in 0..4u64 { check_page(root, ttbr, va + p * 0x1000); }
        } else if d & 1 == 0 {
            check_page(root, ttbr, va);
        } else {
            for k in 0..16u64 { check_page(root, ttbr, va + k * 0x20_0000 + (k & 3) * 0x1000); }
        }
    }
}

fn walk_shadow(root: usize, ttbr: u64, level: u32, table: u64, base: u64, n: u64) {
    let shift = 39 - 9 * level;
    for i in 0..n {
        let d = rd(table + i * 8);
        if d & 1 == 0 { continue; }
        let va = base.wrapping_add(i << shift);
        if level < 3 && d & 3 == 3 {
            walk_shadow(root, ttbr, level + 1, d & ADDR, va, 512);
        } else if level == 3 {
            check_page(root, ttbr, va);
        } else {
            for k in 0..16u64 { check_page(root, ttbr, va + k * 0x2_0000); }
        }
    }
}

fn bad(msg: &str, a: u64, b: u64) {
    unsafe {
        VBAD += 1;
        if VBAD_TOTAL + VBAD <= 5 { println!("HV: {} {:#x} {:#x}", msg, a, b); }
    }
}

/// Compare both sets of tables in both directions, for the upper space and for every cached
/// lower space. Returns the number of differences.
pub fn verify() -> u64 {
    unsafe { VBAD = 0; VRUNS += 1; }
    let v = vregs();
    for root in 0..=NLOW {
        let upper = root == 0;
        let (ttbr, live) = if upper {
            (v.ttbr1 & ADDR16, v.tcr & (1 << 23) == 0 && v.ttbr1 & ADDR16 != 0)
        } else {
            unsafe { (KEYS[root], ROOTS[root] != 0) }
        };
        if !live { continue; }
        let bits = va_bits(upper);
        let base = if upper { !0u64 << bits } else { 0 };
        let top = start16(bits);
        walk_guest(root, ttbr, top, ttbr, base, 1u64 << (bits - entry_shift(top)));
        let start = start4(bits);
        let sroot = unsafe { ROOTS[root] };
        walk_shadow(root, ttbr, start, sroot, base, 1u64 << (bits - (39 - 9 * start)));
    }
    // The space each core is using must be the one its guest asked for.
    let me = core();
    for c in 0..NCORES {
        let g = vregs_of(c);
        if g.sctlr & 1 == 0 { continue; }
        let want = g.ttbr0 & ADDR16;
        let walks = g.tcr & (1 << 7) == 0 && want != 0;
        unsafe {
            let a = ACTIVE[c];
            if walks && (a == 0 || KEYS[a] != want) { bad("active TTBR0 space is not cached:", want, a as u64); }
            if !walks && a != 0 { bad("TTBR0 walks are off but a space is active:", want, a as u64); }
            if c == me && walks && a != 0 && mrs!("ttbr0_el1") & ADDR != ROOTS[a] { bad("TTBR0_EL1 is not the active shadow root:", mrs!("ttbr0_el1"), ROOTS[a]); }
        }
    }
    // Every tracked guest table page must be read-only in stage 2, or edits would go unseen.
    unsafe {
        for t in TRACKED[..NTRACKED].iter() {
            if t.root != 0 && ROOTS[t.root as usize] == 0 { bad("tracked page of a dropped space:", t.pa, t.root as u64); }
            for k in 0..4u64 {
                let pa = t.pa + k * 0x1000;
                let d = S2_L3[((pa - RAM) >> 21) as usize].0[((pa >> 12) & 511) as usize];
                if (d >> 6) & 3 != 1 {
                    bad("tracked table page is writable in stage 2:", pa, 0);
                }
            }
        }
        VBAD_TOTAL += VBAD;
        VBAD
    }
}

pub fn misses() -> u64 { unsafe { MISSES } }
pub fn evicts() -> u64 { unsafe { EVICTS } }

pub fn report() {
    unsafe {
        println!("HV: ttbr0 cache: {} hits, {} misses, {} evictions; stores to pages no longer tracked: {}", HITS, MISSES, EVICTS, UNTRACKED_STORES);
        println!("HV: verify: {} runs, {} pages compared, {} differences", VRUNS, VCHECKS, VBAD_TOTAL);
    }
}

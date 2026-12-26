ENTRY(_start)
SECTIONS {
  . = 0x40080000;
  .text : { KEEP(*(.text.boot)) *(.text .text.*) }
  .rodata : { *(.rodata .rodata.*) }
  .data : { *(.data .data.*) }
  .bss (NOLOAD) : ALIGN(16K) { __bss_start = .; *(.bss .bss.*) *(COMMON) __bss_end = .; }
  . = ALIGN(64K); . += 64K; __stack_top = .;
  ASSERT(. < 0x40400000, "hypervisor too big")
  .guest 0x40400000 : { KEEP(*(.guest)) }
}

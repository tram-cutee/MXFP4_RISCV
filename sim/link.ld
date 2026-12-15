OUTPUT_ARCH(riscv)
ENTRY(_start)
MEMORY
{
    IMEM (rx)  : ORIGIN = 0x00000000, LENGTH = 64K
    DMEM (rw)  : ORIGIN = 0x00010000, LENGTH = 64K
}
SECTIONS
{
    .text   : { *(.text.init) *(.text .text.*) } > IMEM
    .rodata : { *(.rodata .rodata.* .srodata .srodata.*) . = ALIGN(4); } > DMEM
    .data   : { *(.data .data.* .sdata .sdata.*) . = ALIGN(4); } > DMEM
    .bss    : { . = ALIGN(4); __bss_start = .; *(.sbss .sbss.*) *(.bss .bss.*) *(COMMON) . = ALIGN(4); __bss_end = .; } > DMEM
    _stack_top = ORIGIN(DMEM) + LENGTH(DMEM);
    /DISCARD/ : { *(.note*) *(.comment) *(.riscv.attributes) *(.eh_frame*) }
}

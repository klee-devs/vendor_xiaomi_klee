/*
 * ABI compat shim: 4.0.3.0 vendor audio prebuilts were built against a
 * libnbaio_mono MonoPipe ctor taking (size_t, NBAIO_Format const&, bool, bool).
 * Current source provides (size_t, NBAIO_Format const&, bool). The extra arg is
 * unused by callers here, so tail-call the 3-arg ctor.
 */

    .text
    .balign 16

    .globl _ZN7android8MonoPipeC1EmRKNS_12NBAIO_FormatEbb
    .type _ZN7android8MonoPipeC1EmRKNS_12NBAIO_FormatEbb, %function
_ZN7android8MonoPipeC1EmRKNS_12NBAIO_FormatEbb:
    .inst 0xd503245f  /* bti c */
    b _ZN7android8MonoPipeC1EmRKNS_12NBAIO_FormatEb
    .size _ZN7android8MonoPipeC1EmRKNS_12NBAIO_FormatEbb, . - _ZN7android8MonoPipeC1EmRKNS_12NBAIO_FormatEbb

    .globl _ZN7android8MonoPipeC2EmRKNS_12NBAIO_FormatEbb
    .type _ZN7android8MonoPipeC2EmRKNS_12NBAIO_FormatEbb, %function
_ZN7android8MonoPipeC2EmRKNS_12NBAIO_FormatEbb:
    .inst 0xd503245f  /* bti c */
    b _ZN7android8MonoPipeC2EmRKNS_12NBAIO_FormatEb
    .size _ZN7android8MonoPipeC2EmRKNS_12NBAIO_FormatEbb, . - _ZN7android8MonoPipeC2EmRKNS_12NBAIO_FormatEbb

    /* Emit GNU property note so linker accepts BTI-enforced objects. */
    .pushsection .note.gnu.property, "a"
    .balign 8
    .long 4
    .long 0x10
    .long 5
    .asciz "GNU"
    .long 0xc0000000 /* GNU_PROPERTY_AARCH64_FEATURE_1_AND */
    .long 4
    .long 1          /* GNU_PROPERTY_AARCH64_FEATURE_1_BTI */
    .long 0
    .popsection

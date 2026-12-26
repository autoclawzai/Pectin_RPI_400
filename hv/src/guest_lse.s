lse_tests:
    ldr x12, =MB + 0x200
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldadd w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldadd w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldadd w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldadda w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldadda w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldadda w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldadd x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldadd x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldadd x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldadda x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldadda x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldadda x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 381, x23, 13250149445393544974
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclralb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclralb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclralb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclralh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclralh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclralh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclr w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclr w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclr w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclra w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclra w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclra w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclral w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclral w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclral w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclr x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclr x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclr x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclra x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclra x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclra x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclrl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclrl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclrl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldclral x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldclral x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldclral x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 382, x23, 17824221436364183575
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeoralb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeoralb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeoralb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeoralh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeoralh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeoralh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeor w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeor w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeor w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeora w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeora w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeora w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeoral w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeoral w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeoral w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeor x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeor x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeor x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeora x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeora x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeora x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeorl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeorl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeorl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldeoral x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldeoral x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldeoral x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 383, x23, 8218902602471222847
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldseth w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldseth w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldseth w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldset w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldset w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldset w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldseta w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldseta w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldseta w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldset x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldset x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldset x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldseta x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldseta x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldseta x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsetal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsetal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsetal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 384, x23, 7523996667756960059
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmax w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmax w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmax w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmax x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmax x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmax x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmaxal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 385, x23, 862076579954728285
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmin w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmin w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmin w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmina w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmina w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmina w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmin x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmin x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmin x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsmina x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsmina x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsmina x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldsminal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldsminal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldsminal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 386, x23, 11676450339573113662
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumax w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumax w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumax w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumax x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumax x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumax x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumaxal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 387, x23, 11373844531847623040
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminlb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminlh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumin w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumin w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumin w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumina w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumina w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumina w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumin x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumin x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumin x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldumina x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    ldumina x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    ldumina x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    lduminal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    lduminal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    lduminal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 388, x23, 3757586468061040611
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpab w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swplb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swplb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swplb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpalb w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swph w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swph w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swph w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpah w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swplh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swplh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swplh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpalh w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swp w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swp w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swp w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpa w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpl w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpal w2, w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swp x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swp x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swp x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpa x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpl x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    swpal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x7f
    ldr x4, =0xdeadbeefdeadbeef
    swpal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x80000000ffff8001
    ldr x4, =0xdeadbeefdeadbeef
    swpal x2, x4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 389, x23, 4955096611790983536
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casb w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casb w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casab w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casab w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    caslb w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    caslb w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casalb w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casalb w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    cash w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    cash w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casah w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casah w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    caslh w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    caslh w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casalh w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casalh w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    cas w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    cas w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casa w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casa w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casl w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casl w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casal w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casal w2, w3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    cas x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    cas x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casa x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casa x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casl x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casl x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0x1122334455667788
    casal x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x8123456789abcdeb
    ldr x3, =0x1122334455667788
    casal x2, x3, [x12]
    eor x23, x2, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    check 390, x23, 7021209328960631684
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234567
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    casp w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234577
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    casp w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234567
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspa w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234577
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspa w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234567
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspl w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234577
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspl w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234567
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspal w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x89abcdef
    ldr x3, =0x81234577
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspal w2, w3, w4, w5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654321
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    casp x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654331
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    casp x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654321
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspa x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654331
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspa x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654321
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspl x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654331
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspl x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654321
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspal x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    ldr x5, =0xfedcba987654321
    str x5, [x12, #8]
    dmb ish
    ldr x2, =0x8123456789abcdef
    ldr x3, =0xfedcba987654331
    ldr x4, =0x1122334455667788
    ldr x5, =0x99aabbccddeeff00
    caspal x2, x3, x4, x5, [x12]
    eor x23, x2, x23, ror #59
    eor x23, x3, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, [x12, #8]
    eor x23, x5, x23, ror #57
    check 391, x23, 12421117303496682592
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x4, =0xdeadbeefdeadbeef
    ldaprb w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x4, =0xdeadbeefdeadbeef
    ldaprh w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x4, =0xdeadbeefdeadbeef
    ldapr w4, [x12]
    eor x23, x4, x23, ror #59
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x4, =0xdeadbeefdeadbeef
    ldapr x4, [x12]
    eor x23, x4, x23, ror #59
    check 392, x23, 9305357631400070159
    mov x23, #0
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldadd x2, xzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldaddal x2, xzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldadda x2, xzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    swp x2, xzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldsetb w2, wzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldclrlh w2, wzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldeoral w2, wzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldsmaxab w2, wzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    swpalb w2, wzr, [x12]
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    mov x13, sp
    mov sp, x12
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    ldr x2, =0x92a4c6e8f1d3b5a7
    ldr x4, =0xdeadbeefdeadbeef
    ldaddal x2, x4, [sp]
    mov x12, sp
    mov sp, x13
    eor x23, x4, x23, ror #59
    ldr x5, [x12]
    eor x23, x5, x23, ror #57
    ldr x12, =MB + 0x200
    ldr x5, =0x8123456789abcdef
    str x5, [x12]
    dmb ish
    mov x13, sp
    mov sp, x12
    ldr x4, =0xdeadbeefdeadbeef
    ldapr x4, [sp]
    mov sp, x13
    eor x23, x4, x23, ror #59
    check 393, x23, 13528297410774347520
    hvc #9
    lsr x3, x0, #63
    and x4, x0, #0x7fffffffffffffff
    cmp x4, #0
    cset x5, ne
    eor x5, x5, x3
    check 39, x5, 1
    mov x20, #1
    .inst 0x00000000
    check 40, x20, 0x2000000
    ldr x20, =MB
    hvc #10
    cmp x0, #0
    cset x5, ne
    check 401, x5, 1
    add x3, x20, #0x28
    str xzr, [x3]
    add x3, x20, #0x38
    str xzr, [x3]
    dmb ish
    add x3, x20, #0x30
    mov x1, #1
    stlr x1, [x3]
    add x3, x20, #0x28
    mov x4, #500
81:
    mov x5, #1
    ldadd x5, x6, [x3]
    subs x4, x4, #1
    b.ne 81b
    add x3, x20, #0x38
    ldr x22, =0x10000000
82:
    ldar x1, [x3]
    cmp x1, #3
    b.hs 83f
    subs x22, x22, #1
    b.ne 82b
83:
    add x3, x20, #0x28
    ldar x1, [x3]
    check 41, x1, 2000
    b xl_tests

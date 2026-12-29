// RUN: not python3 -m riscemu -o ignore_exit_code %s
// RUN: python3 -m riscemu -v -o add_accept_imm,ignore_exit_code %s | filecheck %s
        .text
        addi    t0, zero, 9
        add     t1, t0, -14
        add     a0, t0, t1
        addi    a7, zero, SCALL_EXIT
        scall

// CHECK: [CPU] Program exited with code 4

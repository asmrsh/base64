# SysV ABI. All standard caller-saved registers may be clobbered.
.ifndef BASE64_API_INC
.equ BASE64_API_INC, 1

.extern base64_decode            # in: rdi, rsi, rdx, rcx | ret: rax
.extern base64_encode            # in: rdi, rsi, rdx, rcx | ret: rax

.endif

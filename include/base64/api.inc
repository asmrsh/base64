# SysV ABI. All standard caller-saved registers may be clobbered.
.ifndef ASMR_BASE64_API_INC
.equ ASMR_BASE64_API_INC, 1

.equ BASE64_OUTPUT_TOO_SMALL, -1
.equ BASE64_INVALID_INPUT, -2

# rdi=input, rsi=input length, rdx=output, rcx=capacity. Returns bytes written or -1.
.extern base64_encode               # in: rdi, rsi, rdx, rcx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: rax

# Same arguments. Returns bytes written, -1 for capacity, or -2 for malformed input.
.extern base64_decode               # in: rdi, rsi, rdx, rcx | clobber: rax, rcx, rdx, rsi, rdi, r8, r9, r10, r11, xmm0-xmm15 | ret: rax

.endif

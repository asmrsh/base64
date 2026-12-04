#ifndef ASMR_BASE64_H
#define ASMR_BASE64_H
#include <stddef.h>
#include <stdint.h>

#define BASE64_OUTPUT_TOO_SMALL (-1)
#define BASE64_INVALID_INPUT (-2)

#ifdef __cplusplus
extern "C" {
#endif

/* Return bytes written, BASE64_OUTPUT_TOO_SMALL for insufficient capacity,
 * or BASE64_INVALID_INPUT for malformed input (decode only).
 * Uses the standard RFC 4648 alphabet and canonical padding. Buffers must
 * be valid and disjoint, each length at most PTRDIFF_MAX, with non-null pointers even when empty.
 * Decode may write a prefix to out before reporting an error. */
ptrdiff_t base64_encode(const uint8_t *input, size_t length, uint8_t *out, size_t capacity);
ptrdiff_t base64_decode(const uint8_t *input, size_t length, uint8_t *out, size_t capacity);

#ifdef __cplusplus
}
#endif
#endif

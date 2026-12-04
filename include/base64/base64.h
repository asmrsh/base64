#ifndef BASE64_H
#define BASE64_H
#include <stddef.h>
#include <stdint.h>

/* Return bytes written, -1 for insufficient capacity, -2 for malformed input.
 * Uses the standard RFC 4648 alphabet and canonical padding. Buffers must
 * be valid and disjoint, including non-null pointers for empty slices. */
ptrdiff_t base64_encode(const uint8_t *input, size_t length, uint8_t *out, size_t capacity);
ptrdiff_t base64_decode(const uint8_t *input, size_t length, uint8_t *out, size_t capacity);
#endif

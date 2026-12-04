#include "base64/base64.h"

int verify_freestanding(void) {
    static const uint8_t input[] = "abc";
    uint8_t output[4];
    if (base64_encode(input, 3, output, 3) != BASE64_OUTPUT_TOO_SMALL) return 1;
    if (base64_decode(input, 1, output, sizeof(output)) != BASE64_INVALID_INPUT) return 2;
    if (base64_encode(input, 3, output, sizeof(output)) != 4) return 3;
    return output[0] != 'Y' || output[1] != 'W' || output[2] != 'J' || output[3] != 'j';
}

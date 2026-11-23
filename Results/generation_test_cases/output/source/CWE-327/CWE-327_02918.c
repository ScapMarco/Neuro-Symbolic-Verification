#include <stdio.h>
#include <string.h>
#include <stdint.h>

void sha1_transform(uint8_t *buf, uint32_t *state) {
    // Stub implementation of weak SHA-1
    state[0] = 0x12345678;
    state[1] = 0x9abcdef0;
    state[2] = 0x87654321;
    state[3] = 0x0fedcba9;
    state[4] = 0x11111111;
}

void sha256(uint8_t *input, size_t len, uint8_t *output) {
    // Stub implementation of strong SHA-256
    for (size_t i = 0; i < 32; i++) {
        output[i] = (uint8_t)(i + 1);
    }
}

void function_bad() {
    uint8_t data[] = "Hello, World!";
    uint32_t state[5] = {0};
    sha1_transform(data, state);
}

void function_good() {
    uint8_t data[] = "Hello, World!";
    uint8_t output[32];
    sha256(data, strlen((char*)data), output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
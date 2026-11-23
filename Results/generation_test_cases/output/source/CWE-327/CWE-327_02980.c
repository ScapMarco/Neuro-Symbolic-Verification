#include <stdio.h>
#include <string.h>
#include <stdint.h>

void ripemd160(const uint8_t *input, size_t len, uint8_t *output) {
    // Dummy implementation for testing
    memset(output, 0, 20);
    if (len > 0) {
        output[0] = input[0];
        output[1] = input[1];
        output[2] = input[2];
    }
}

void sha256(const uint8_t *input, size_t len, uint8_t *output) {
    // Dummy implementation for testing
    memset(output, 0, 32);
    if (len > 0) {
        output[0] = input[0];
        output[1] = input[1];
        output[2] = input[2];
    }
}

void function_bad() {
    uint8_t data[] = "Hello, World!";
    uint8_t hash[20];
    ripemd160(data, strlen((char*)data), hash);
}

void function_good() {
    uint8_t data[] = "Hello, World!";
    uint8_t hash[32];
    sha256(data, strlen((char*)data), hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdint.h>

void des_ecb_encrypt(uint8_t *input, uint8_t *output, uint8_t *key) {
    // Weak DES ECB encryption stub
    for (int i = 0; i < 8; i++) {
        output[i] = input[i] ^ key[i % 8];
    }
}

void sha256(uint8_t *input, uint8_t *output, size_t len) {
    // SHA-256 hash stub
    for (int i = 0; i < 32; i++) {
        output[i] = (uint8_t)(i + len);
    }
}

void function_bad() {
    uint8_t data[8] = {0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48};
    uint8_t key[8] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    uint8_t encrypted[8];
    des_ecb_encrypt(data, encrypted, key);
}

void function_good() {
    uint8_t data[8] = {0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48};
    uint8_t hash[32];
    sha256(data, hash, 8);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdint.h>

void des_ecb_encrypt(const uint8_t* input, const uint8_t* key, uint8_t* output) {
    // Weak DES ECB encryption stub
    for (int i = 0; i < 8; i++) {
        output[i] = input[i] ^ key[i % 8];
    }
}

void sha256(const uint8_t* input, size_t len, uint8_t* output) {
    // SHA-256 hash stub
    for (int i = 0; i < 32; i++) {
        output[i] = (uint8_t)(i + len);
    }
}

void function_bad() {
    uint8_t key[8] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    uint8_t data[8] = {0x42, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42};
    uint8_t encrypted[8];
    
    des_ecb_encrypt(data, key, encrypted);
}

void function_good() {
    uint8_t data[8] = {0x42, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42, 0x42};
    uint8_t hash[32];
    
    sha256(data, 8, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
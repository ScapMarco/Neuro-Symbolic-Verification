#include <stdio.h>
#include <string.h>
#include <stdint.h>

void des_cbc_encrypt(uint8_t *input, uint8_t *output, int length, uint8_t *key, uint8_t *iv) {
    // Stub implementation of broken DES CBC encryption
    for (int i = 0; i < length; i++) {
        output[i] = input[i] ^ key[i % 8] ^ iv[i % 8];
    }
}

void sha256(uint8_t *input, uint8_t *output, int length) {
    // Stub implementation of SHA-256 hashing
    for (int i = 0; i < 32; i++) {
        output[i] = (uint8_t)(i + length);
    }
}

void function_bad() {
    uint8_t data[] = "Sensitive data to encrypt";
    uint8_t encrypted[20];
    uint8_t key[8] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    uint8_t iv[8] = {0xFE, 0xDC, 0xBA, 0x98, 0x76, 0x54, 0x32, 0x10};
    
    des_cbc_encrypt(data, encrypted, sizeof(data), key, iv);
}

void function_good() {
    uint8_t data[] = "Sensitive data to hash";
    uint8_t hash[32];
    
    sha256(data, hash, sizeof(data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
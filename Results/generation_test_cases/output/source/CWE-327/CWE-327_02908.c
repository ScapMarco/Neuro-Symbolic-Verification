#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void rc2_cbc_encrypt(unsigned char *data, int length, unsigned char *key, unsigned char *iv) {
    // Stub implementation representing a weak cryptographic primitive
    for (int i = 0; i < length; i++) {
        data[i] ^= key[i % 16] ^ iv[i % 8];
    }
}

void sha256(unsigned char *data, int length, unsigned char *output) {
    // Stub implementation representing a strong cryptographic primitive
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + length % 256);
    }
}

void function_bad() {
    unsigned char data[] = "Sensitive data to encrypt";
    unsigned char key[16] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF, 0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    unsigned char iv[8] = {0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88};
    
    rc2_cbc_encrypt(data, sizeof(data) - 1, key, iv);
}

void function_good() {
    unsigned char data[] = "Sensitive data to hash";
    unsigned char output[32];
    unsigned char key[16] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF, 0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    
    sha256(data, sizeof(data) - 1, output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
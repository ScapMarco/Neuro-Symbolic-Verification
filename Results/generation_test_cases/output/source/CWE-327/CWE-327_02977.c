#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_cbc_encrypt(unsigned char *data, int length, unsigned char *key, unsigned char *iv) {
    // Weak RC2 encryption stub
    for (int i = 0; i < length; i++) {
        data[i] ^= key[i % 16] ^ iv[i % 8];
    }
}

void sha256(unsigned char *data, int length, unsigned char *output) {
    // SHA-256 hash stub
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + length);
    }
}

void function_bad() {
    unsigned char data[] = "Sensitive data to encrypt";
    unsigned char key[16] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xab, 0xcd, 0xef, 0x12, 0x34, 0x56, 0x78, 0x90, 0xab, 0xcd, 0xef};
    unsigned char iv[8] = {0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77, 0x88};
    rc2_cbc_encrypt(data, strlen((char*)data), key, iv);
}

void function_good() {
    unsigned char data[] = "Sensitive data to hash";
    unsigned char output[32];
    sha256(data, strlen((char*)data), output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
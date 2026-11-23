#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_cbc_encrypt(unsigned char *data, int length, unsigned char *key, unsigned char *iv) {
    // Stub implementation of weak RC2 algorithm
    for (int i = 0; i < length; i++) {
        data[i] ^= key[i % 16] ^ iv[i % 8];
    }
}

void sha256(unsigned char *data, int length, unsigned char *output) {
    // Stub implementation of SHA-256
    memset(output, 0x42, 32);
}

void function_bad() {
    unsigned char data[] = "Sensitive data to encrypt";
    unsigned char key[16] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10};
    unsigned char iv[8] = {0x10, 0x11, 0x12, 0x13, 0x14, 0x15, 0x16, 0x17};
    
    rc2_cbc_encrypt(data, strlen((char*)data), key, iv);
}

void function_good() {
    unsigned char data[] = "Sensitive data to encrypt";
    unsigned char output[32];
    
    sha256(data, strlen((char*)data), output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
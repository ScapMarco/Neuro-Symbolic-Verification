#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_ecb_encrypt(unsigned char *data, int len, unsigned char *key, unsigned char *output) {
    // Weak RC2 ECB implementation - vulnerable to attacks
    for (int i = 0; i < len; i++) {
        output[i] = data[i] ^ key[i % 16];
    }
}

void sha256(unsigned char *data, int len, unsigned char *output) {
    // Stub for secure SHA-256 implementation
    memset(output, 0x42, 32); // Simplified mock
}

void function_bad() {
    unsigned char data[] = "Sensitive data to encrypt";
    unsigned char key[16] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10};
    unsigned char output[20];
    
    rc2_ecb_encrypt(data, strlen((char*)data), key, output);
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
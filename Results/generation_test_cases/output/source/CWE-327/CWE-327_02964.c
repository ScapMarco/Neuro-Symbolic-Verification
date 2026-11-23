#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_encrypt(unsigned char *data, int len, unsigned char *key, unsigned char *output) {
    // Simulate a weak RC2 encryption
    for (int i = 0; i < len; i++) {
        output[i] = data[i] ^ key[i % 8];
    }
}

void sha256(unsigned char *data, int len, unsigned char *output) {
    // Simulate a secure SHA-256 hash
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + len);
    }
}

void function_bad() {
    unsigned char data[] = "Sensitive data";
    unsigned char key[] = "secretkey";
    unsigned char output[16];
    
    rc2_encrypt(data, strlen((char*)data), key, output);
}

void function_good() {
    unsigned char data[] = "Sensitive data";
    unsigned char output[32];
    
    sha256(data, strlen((char*)data), output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
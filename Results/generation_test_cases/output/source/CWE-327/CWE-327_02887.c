#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_cbc_encrypt(unsigned char *input, unsigned char *output, int length, unsigned char *key, unsigned char *iv) {
    // Weak DES implementation - just a stub for demonstration
    for (int i = 0; i < length; i++) {
        output[i] = input[i] ^ key[i % 8] ^ iv[i % 8];
    }
}

void sha256(unsigned char *input, unsigned char *output, int length) {
    // SHA-256 implementation - just a stub for demonstration
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + length);
    }
}

void function_bad() {
    unsigned char key[8] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    unsigned char iv[8] = {0x00, 0x11, 0x22, 0x33, 0x44, 0x55, 0x66, 0x77};
    unsigned char data[] = "Hello World";
    unsigned char encrypted[12];
    
    des_cbc_encrypt(data, encrypted, strlen((char*)data), key, iv);
}

void function_good() {
    unsigned char data[] = "Hello World";
    unsigned char hash[32];
    
    sha256(data, hash, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
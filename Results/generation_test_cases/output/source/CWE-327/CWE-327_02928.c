#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_ecb_encrypt(unsigned char *data, int data_len, unsigned char *key, unsigned char *output) {
    // Simulate a weak RC2 ECB encryption
    for (int i = 0; i < data_len; i++) {
        output[i] = data[i] ^ key[i % 16];
    }
}

void sha256(unsigned char *data, int data_len, unsigned char *output) {
    // Simulate SHA-256 hashing
    memset(output, 0x42, 32); // Fill with dummy data
}

void function_bad() {
    unsigned char data[] = "Hello World";
    unsigned char key[] = "1234567890123456";
    unsigned char output[12];
    
    rc2_ecb_encrypt(data, strlen((char*)data), key, output);
}

void function_good() {
    unsigned char data[] = "Hello World";
    unsigned char output[32];
    
    sha256(data, strlen((char*)data), output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
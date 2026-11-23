#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_set_key(unsigned char *key, int key_len) {
    // Stub implementation for RC2 weak cryptographic algorithm
    if (key_len < 5 || key_len > 128) {
        return;
    }
    // Simulate weak key setup
    unsigned char dummy = 0;
    for (int i = 0; i < key_len; i++) {
        dummy ^= key[i];
    }
    if (dummy == 0) {
        printf("Weak key detected in RC2\n");
    }
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub implementation for SHA-256 secure cryptographic algorithm
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + len);
    }
}

void function_bad() {
    unsigned char weak_key[16] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10};
    rc2_set_key(weak_key, 16);
}

void function_good() {
    unsigned char data[20] = "secure data for hashing";
    unsigned char hash[32];
    sha256(data, 20, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc4_set_key(unsigned char *key, int keylen) {
    // Stub implementation of weak RC4 algorithm
    printf("RC4 key set with length: %d\n", keylen);
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub implementation of SHA-256 algorithm
    printf("SHA-256 computed on %d bytes\n", len);
    memset(output, 0x42, 32); // Fill with dummy data
}

void function_bad() {
    unsigned char weak_key[16] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 
                                  0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10};
    rc4_set_key(weak_key, 16);
}

void function_good() {
    unsigned char data[10] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A};
    unsigned char hash[32];
    sha256(data, 10, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
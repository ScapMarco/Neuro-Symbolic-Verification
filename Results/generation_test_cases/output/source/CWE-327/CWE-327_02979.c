#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_decrypt(unsigned char *data, int len) {
    // Weak RC2 decryption stub
    for (int i = 0; i < len; i++) {
        data[i] ^= 0x42;
    }
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub for secure SHA-256 hash
    memset(output, 0x42, 32);
}

void function_bad() {
    unsigned char data[] = "Sensitive data for weak crypto";
    int len = strlen((char*)data);
    rc2_decrypt(data, len);
    printf("Weak crypto applied to: %s\n", data);
}

void function_good() {
    unsigned char data[] = "Sensitive data for secure crypto";
    int len = strlen((char*)data);
    unsigned char hash[32];
    sha256(data, len, hash);
    printf("Secure hash computed\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
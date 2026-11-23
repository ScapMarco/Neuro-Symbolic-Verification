#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_ecb_encrypt(unsigned char *data, int len, unsigned char *key, unsigned char *out) {
    // Simulate weak RC2 ECB encryption
    for (int i = 0; i < len; i++) {
        out[i] = data[i] ^ key[i % 8];
    }
}

void sha256(unsigned char *data, int len, unsigned char *out) {
    // Simulate SHA-256 hashing
    for (int i = 0; i < 32; i++) {
        out[i] = (unsigned char)(i + len);
    }
}

void function_bad() {
    unsigned char data[] = "SensitiveData";
    unsigned char key[] = "12345678";
    unsigned char encrypted[12];
    
    rc2_ecb_encrypt(data, 12, key, encrypted);
}

void function_good() {
    unsigned char data[] = "SensitiveData";
    unsigned char hash[32];
    
    sha256(data, 12, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
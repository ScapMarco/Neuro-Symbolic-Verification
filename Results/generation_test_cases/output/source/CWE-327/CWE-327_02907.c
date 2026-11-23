#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void md4_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Weak MD4 implementation stub
    memset(digest, 0, 16);
    for (size_t i = 0; i < len && i < 16; i++) {
        digest[i] = data[i];
    }
}

void sha256_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Strong SHA-256 implementation stub
    memset(digest, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        digest[i] = data[i];
    }
}

void function_bad() {
    unsigned char data[] = "test data for weak hash";
    unsigned char digest[16];
    md4_final(digest, data, strlen((char*)data));
}

void function_good() {
    unsigned char data[] = "test data for strong hash";
    unsigned char digest[32];
    sha256_final(digest, data, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
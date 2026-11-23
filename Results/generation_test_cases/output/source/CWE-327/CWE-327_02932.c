#include <stdio.h>
#include <string.h>
#include <stdint.h>

void sha1_final(unsigned char *digest, const unsigned char *input, size_t len) {
    // Stub implementation of SHA-1 (broken)
    memset(digest, 0, 20);
    for (size_t i = 0; i < len && i < 20; i++) {
        digest[i] = input[i];
    }
}

void sha256_final(unsigned char *digest, const unsigned char *input, size_t len) {
    // Stub implementation of SHA-256 (secure)
    memset(digest, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        digest[i] = input[i];
    }
}

void function_bad() {
    unsigned char digest[20];
    const char *data = "test data for weak hash";
    sha1_final(digest, (const unsigned char *)data, strlen(data));
}

void function_good() {
    unsigned char digest[32];
    const char *data = "test data for secure hash";
    sha256_final(digest, (const unsigned char *)data, strlen(data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
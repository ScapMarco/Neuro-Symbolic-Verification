#include <stdio.h>
#include <string.h>
#include <stdint.h>

void md4_final(uint8_t *digest, const uint8_t *data, size_t len) {
    // Stub implementation of MD4 hash function (broken/crypto-risky)
    memset(digest, 0, 16);
    for (size_t i = 0; i < len && i < 16; i++) {
        digest[i] = data[i];
    }
}

void sha256_final(uint8_t *digest, const uint8_t *data, size_t len) {
    // Stub implementation of SHA-256 hash function (secure)
    memset(digest, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        digest[i] = data[i];
    }
}

void function_bad() {
    uint8_t data[] = "Hello, World!";
    uint8_t digest[16];
    md4_final(digest, data, strlen((char*)data));
}

void function_good() {
    uint8_t data[] = "Hello, World!";
    uint8_t digest[32];
    sha256_final(digest, data, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
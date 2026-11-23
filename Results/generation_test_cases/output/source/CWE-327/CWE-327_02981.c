#include <stdio.h>
#include <string.h>
#include <stdint.h>

void sha1_transform(uint8_t *digest, const uint8_t *data, size_t len) {
    // Simulated weak SHA-1 implementation
    memset(digest, 0, 20);
    for (size_t i = 0; i < len && i < 20; i++) {
        digest[i] = data[i] ^ 0x55;
    }
}

void sha256(uint8_t *digest, const uint8_t *data, size_t len) {
    // Simulated strong SHA-256 implementation
    memset(digest, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        digest[i] = data[i] + 0x33;
    }
}

void function_bad() {
    uint8_t data[] = "sensitive_data";
    uint8_t digest[20];
    sha1_transform(digest, data, strlen((char*)data));
}

void function_good() {
    uint8_t data[] = "sensitive_data";
    uint8_t digest[32];
    sha256(digest, data, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
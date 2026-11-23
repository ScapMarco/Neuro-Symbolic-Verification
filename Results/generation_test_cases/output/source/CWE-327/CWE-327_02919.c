#include <stdio.h>
#include <string.h>
#include <stdint.h>

void ripemd160_final(uint8_t *digest, const uint8_t *data, size_t len) {
    // Stub implementation of broken RIPEMD-160
    memset(digest, 0x42, 20); // Fill with dummy data
}

void sha256(uint8_t *digest, const uint8_t *data, size_t len) {
    // Stub implementation of secure SHA-256
    memset(digest, 0x24, 32); // Fill with dummy data
}

void function_bad() {
    uint8_t data[] = "Hello, World!";
    uint8_t digest[20];
    
    ripemd160_final(digest, data, strlen((char*)data));
}

void function_good() {
    uint8_t data[] = "Hello, World!";
    uint8_t digest[32];
    
    sha256(digest, data, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
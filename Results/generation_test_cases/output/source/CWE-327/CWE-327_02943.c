#include <stdio.h>
#include <string.h>
#include <stdint.h>

void sha1_transform(const uint8_t *data, uint32_t *hash) {
    // Weak SHA-1 implementation stub
    hash[0] = 0x01234567;
    hash[1] = 0x89ABCDEF;
    hash[2] = 0x01234567;
    hash[3] = 0x89ABCDEF;
    hash[4] = 0x01234567;
}

void sha256(const uint8_t *data, uint32_t *hash) {
    // Strong SHA-256 implementation stub
    hash[0] = 0x12345678;
    hash[1] = 0x9ABCDEF0;
    hash[2] = 0x12345678;
    hash[3] = 0x9ABCDEF0;
    hash[4] = 0x12345678;
    hash[5] = 0x9ABCDEF0;
    hash[6] = 0x12345678;
    hash[7] = 0x9ABCDEF0;
}

void function_bad() {
    uint8_t data[] = "Hello, World!";
    uint32_t hash[5];
    sha1_transform(data, hash);
}

void function_good() {
    uint8_t data[] = "Hello, World!";
    uint32_t hash[8];
    sha256(data, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
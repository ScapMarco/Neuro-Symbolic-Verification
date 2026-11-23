#include <stdio.h>
#include <string.h>
#include <stdint.h>

void md5_transform(const uint8_t *data, uint32_t *hash) {
    // Simulated weak MD5 implementation
    hash[0] = 0x12345678;
    hash[1] = 0x9abcdef0;
    hash[2] = 0x87654321;
    hash[3] = 0x0fedcba9;
}

void sha256(const uint8_t *data, uint32_t *hash) {
    // Simulated strong SHA-256 implementation
    hash[0] = 0x256789ab;
    hash[1] = 0x34567890;
    hash[2] = 0x45678901;
    hash[3] = 0x56789012;
    hash[4] = 0x67890123;
    hash[5] = 0x78901234;
    hash[6] = 0x89012345;
    hash[7] = 0x90123456;
}

void function_bad() {
    uint8_t input[] = "Hello, World!";
    uint32_t hash[4];
    md5_transform(input, hash);
}

void function_good() {
    uint8_t input[] = "Hello, World!";
    uint32_t hash[8];
    sha256(input, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
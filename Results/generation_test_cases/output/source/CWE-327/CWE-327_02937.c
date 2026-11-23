#include <stdio.h>
#include <string.h>
#include <stdint.h>

void ripemd160(const unsigned char *input, size_t len, unsigned char *output) {
    // Weak cryptographic hash function - stub implementation
    memset(output, 0, 20);
    for (size_t i = 0; i < len && i < 20; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256(const unsigned char *input, size_t len, unsigned char *output) {
    // Strong cryptographic hash function - stub implementation
    memset(output, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        output[i] = input[i] + 0x33;
    }
}

void function_bad() {
    unsigned char data[] = "test data for weak hash";
    unsigned char hash[20];
    ripemd160(data, strlen((char*)data), hash);
    printf("Weak hash result: ");
    for (int i = 0; i < 20; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char data[] = "test data for strong hash";
    unsigned char hash[32];
    sha256(data, strlen((char*)data), hash);
    printf("Strong hash result: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
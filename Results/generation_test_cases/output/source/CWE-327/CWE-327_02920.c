#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void ripemd160_init(unsigned char *hash, const unsigned char *data, size_t len) {
    // Stub implementation of broken RIPEMD-160 hash
    memset(hash, 0, 20);
    for (size_t i = 0; i < len && i < 20; i++) {
        hash[i] = data[i] ^ 0x55;
    }
}

void sha256(unsigned char *hash, const unsigned char *data, size_t len) {
    // Stub implementation of secure SHA-256 hash
    memset(hash, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        hash[i] = data[i] ^ 0xAA;
    }
}

void function_bad() {
    unsigned char data[] = "Hello, World!";
    unsigned char hash[20];
    ripemd160_init(hash, data, strlen((char*)data));
    printf("RIPEMD-160 hash: ");
    for (int i = 0; i < 20; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char data[] = "Hello, World!";
    unsigned char hash[32];
    sha256(hash, data, strlen((char*)data));
    printf("SHA-256 hash: ");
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
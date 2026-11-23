#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// Weak cryptographic primitive sink function
void mdc2(const unsigned char *input, unsigned char *output, unsigned int *length) {
    // Simulate weak MD2 hashing
    for (int i = 0; i < 16; i++) {
        output[i] = input[i] ^ 0x55;
    }
    *length = 16;
}

// Safe cryptographic primitive replacement
void sha256(const unsigned char *input, unsigned char *output, unsigned int *length) {
    // Simulate SHA-256 hashing
    for (int i = 0; i < 32; i++) {
        output[i] = input[i] ^ 0xAA;
    }
    *length = 32;
}

void function_bad() {
    unsigned char data[] = "Hello, World!";
    unsigned char hash[16];
    unsigned int hash_len = 0;
    
    mdc2(data, hash, &hash_len);
    
    printf("Weak hash result (MD2): ");
    for (int i = 0; i < hash_len; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char data[] = "Hello, World!";
    unsigned char hash[32];
    unsigned int hash_len = 0;
    
    sha256(data, hash, &hash_len);
    
    printf("Strong hash result (SHA-256): ");
    for (int i = 0; i < hash_len; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
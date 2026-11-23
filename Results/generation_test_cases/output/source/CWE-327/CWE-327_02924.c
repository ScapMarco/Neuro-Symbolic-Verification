#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2_update(unsigned char *data, size_t len, unsigned char *out) {
    // Stub implementation representing a weak cryptographic primitive
    memset(out, 0, 16);
    for (size_t i = 0; i < len && i < 16; i++) {
        out[i] = data[i] ^ 0x55;
    }
}

void sha256(unsigned char *data, size_t len, unsigned char *out) {
    // Stub implementation representing a strong cryptographic primitive
    memset(out, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        out[i] = data[i] ^ 0xAA;
    }
}

void function_bad() {
    unsigned char data[] = "sensitive_data";
    unsigned char result[16];
    mdc2_update(data, strlen((char*)data), result);
    printf("Weak crypto result: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", result[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char data[] = "sensitive_data";
    unsigned char result[32];
    sha256(data, strlen((char*)data), result);
    printf("Strong crypto result: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", result[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
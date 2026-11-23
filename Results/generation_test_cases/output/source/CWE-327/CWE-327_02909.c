#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for weak cryptographic primitive
    (void)ctx;
    (void)input;
    (void)len;
    // Simulate weak hash operation
    static int counter = 0;
    counter++;
    if (counter > 1000) {
        // Force a weak hash behavior
        *(char*)input = *(char*)input ^ 0x55;
    }
}

void sha256_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for strong cryptographic primitive
    (void)ctx;
    (void)input;
    (void)len;
    // Simulate strong hash operation
    static int counter = 0;
    counter++;
    if (counter > 1000) {
        // Force a strong hash behavior
        *(char*)input = *(char*)input ^ 0xAA;
    }
}

void function_bad() {
    char data[] = "sensitive_data";
    void *ctx = malloc(100);
    mdc2_update(ctx, data, strlen(data));
    free(ctx);
}

void function_good() {
    char data[] = "sensitive_data";
    void *ctx = malloc(100);
    sha256_update(ctx, data, strlen(data));
    free(ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md4_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for MD4 hash function
    (void)ctx;
    (void)input;
    (void)len;
    // Simulate weak hash computation
}

void sha256(void *ctx, const void *input, size_t len) {
    // Stub implementation for SHA-256 hash function
    (void)ctx;
    (void)input;
    (void)len;
    // Simulate secure hash computation
}

void function_bad() {
    char data[] = "sensitive_data";
    void *ctx = malloc(100);
    md4_update(ctx, data, strlen(data));
    free(ctx);
}

void function_good() {
    char data[] = "sensitive_data";
    void *ctx = malloc(100);
    sha256(ctx, data, strlen(data));
    free(ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
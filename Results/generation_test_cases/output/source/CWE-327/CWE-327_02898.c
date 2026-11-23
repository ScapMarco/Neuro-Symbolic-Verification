#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md4_init(void* ctx) {
    // Stub implementation for MD4 hash initialization
    memset(ctx, 0, 16);
}

void sha256_init(void* ctx) {
    // Stub implementation for SHA-256 hash initialization
    memset(ctx, 0, 32);
}

void function_bad() {
    char data[] = "sensitive_data";
    void* ctx = malloc(16);
    md4_init(ctx);
    printf("Using broken MD4 algorithm\n");
    free(ctx);
}

void function_good() {
    char data[] = "sensitive_data";
    void* ctx = malloc(32);
    sha256_init(ctx);
    printf("Using secure SHA-256 algorithm\n");
    free(ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
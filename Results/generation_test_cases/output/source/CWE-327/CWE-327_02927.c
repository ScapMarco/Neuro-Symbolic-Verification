#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md4_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for MD4 hash function
    (void)ctx;
    (void)input;
    (void)len;
    // Simulate MD4 processing
}

void sha256(void *ctx, const void *input, size_t len) {
    // Stub implementation for SHA-256 hash function
    (void)ctx;
    (void)input;
    (void)len;
    // Simulate SHA-256 processing
}

void function_bad() {
    char data[] = "Hello, World!";
    void *ctx;
    md4_update(ctx, data, strlen(data));
}

void function_good() {
    char data[] = "Hello, World!";
    void *ctx;
    sha256(ctx, data, strlen(data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
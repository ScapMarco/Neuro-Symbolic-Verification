#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void ripemd160_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for demonstration
    (void)ctx;
    (void)input;
    (void)len;
}

void sha256(void *ctx, const void *input, size_t len) {
    // Stub implementation for demonstration
    (void)ctx;
    (void)input;
    (void)len;
}

void function_bad() {
    char data[] = "test data for weak hash";
    void *ctx = malloc(100);
    ripemd160_update(ctx, data, strlen(data));
    free(ctx);
}

void function_good() {
    char data[] = "test data for strong hash";
    void *ctx = malloc(100);
    sha256(ctx, data, strlen(data));
    free(ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
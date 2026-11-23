#include <stdio.h>
#include <stdlib.h>
#include <string.h>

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
    char data[] = "Hello, World!";
    void *ctx;
    ripemd160_update(ctx, data, strlen(data));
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
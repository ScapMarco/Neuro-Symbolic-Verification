#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md4_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for MD4 hash function
    (void)ctx;
    (void)input;
    (void)len;
    // This is a dummy implementation to make code compile
    // In real scenario, this would actually compute MD4 hash
}

void sha256(void *ctx, const void *input, size_t len) {
    // Stub implementation for SHA256 hash function
    (void)ctx;
    (void)input;
    (void)len;
    // This is a dummy implementation to make code compile
    // In real scenario, this would actually compute SHA256 hash
}

void function_bad() {
    char data[] = "Sensitive data to hash";
    void *ctx = malloc(100);
    md4_update(ctx, data, strlen(data));
    free(ctx);
}

void function_good() {
    char data[] = "Sensitive data to hash";
    void *ctx = malloc(100);
    sha256(ctx, data, strlen(data));
    free(ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
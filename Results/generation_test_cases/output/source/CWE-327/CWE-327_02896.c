#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sha1_update(void* ctx, const void* data, size_t len) {
    // Stub implementation for SHA-1
    (void)ctx;
    (void)data;
    (void)len;
}

void sha256(void* ctx, const void* data, size_t len) {
    // Stub implementation for SHA-256
    (void)ctx;
    (void)data;
    (void)len;
}

void function_bad() {
    char* data = "sensitive data";
    void* ctx = malloc(100);
    sha1_update(ctx, data, strlen(data));
    free(ctx);
}

void function_good() {
    char* data = "sensitive data";
    void* ctx = malloc(100);
    sha256(ctx, data, strlen(data));
    free(ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void md5_update(void* ctx, const void* data, size_t len) {
    // Stub implementation for MD5 update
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
    char* data = "sensitive_data";
    void* md5_ctx = malloc(100);
    md5_update(md5_ctx, data, strlen(data));
    free(md5_ctx);
}

void function_good() {
    char* data = "sensitive_data";
    void* sha256_ctx = malloc(100);
    sha256(sha256_ctx, data, strlen(data));
    free(sha256_ctx);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
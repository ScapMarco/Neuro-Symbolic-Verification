#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for MD5 update
    (void)ctx;
    (void)input;
    (void)len;
}

void sha256(void *ctx, const void *input, size_t len) {
    // Stub implementation for SHA-256
    (void)ctx;
    (void)input;
    (void)len;
}

void function_bad() {
    char data[] = "sensitive_data";
    void *md5_ctx;
    md5_update(md5_ctx, data, strlen(data));
}

void function_good() {
    char data[] = "sensitive_data";
    void *sha256_ctx;
    sha256(sha256_ctx, data, strlen(data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void sha1_update(void *ctx, const void *input, size_t len) {
    // Stub implementation for SHA1 update
    (void)ctx;
    (void)input;
    (void)len;
}

void sha256(void *ctx, const void *input, size_t len) {
    // Stub implementation for SHA256 update
    (void)ctx;
    (void)input;
    (void)len;
}

void function_bad() {
    char data[] = "test data for hashing";
    void *ctx;
    sha1_update(ctx, data, strlen(data));
}

void function_good() {
    char data[] = "test data for hashing";
    void *ctx;
    sha256(ctx, data, strlen(data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
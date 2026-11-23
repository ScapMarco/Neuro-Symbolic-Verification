#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sha1_update(void* context, const void* data, size_t len) {
    // Stub implementation for SHA-1
    (void)context;
    (void)data;
    (void)len;
}

void sha256_update(void* context, const void* data, size_t len) {
    // Stub implementation for SHA-256
    (void)context;
    (void)data;
    (void)len;
}

void function_bad() {
    char* data = "sensitive_data";
    void* context = malloc(100);
    sha1_update(context, data, strlen(data));
    free(context);
}

void function_good() {
    char* data = "sensitive_data";
    void* context = malloc(100);
    sha256_update(context, data, strlen(data));
    free(context);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
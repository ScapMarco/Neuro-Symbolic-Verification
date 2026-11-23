#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void ripemd160_init(void* ctx) {
    // Stub implementation for weak cryptographic algorithm
    memset(ctx, 0, 20);
}

void sha256(void* input, size_t len, void* output) {
    // Stub implementation for secure cryptographic algorithm
    memset(output, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        ((char*)output)[i] = ((char*)input)[i];
    }
}

void function_bad() {
    char data[] = "test data for weak hash";
    char hash[20];
    ripemd160_init(hash);
    // Vulnerable: using broken RIPEMD-160 algorithm
    for (int i = 0; i < 20; i++) {
        hash[i] = data[i % strlen(data)];
    }
}

void function_good() {
    char data[] = "test data for secure hash";
    char hash[32];
    // Secure: using SHA-256 instead
    sha256(data, strlen(data), hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
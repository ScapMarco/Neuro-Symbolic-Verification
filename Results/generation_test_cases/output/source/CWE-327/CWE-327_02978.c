#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2_update(unsigned char *data, size_t len, unsigned char *out) {
    // Simulated weak cryptographic function (MD5-like behavior)
    for (int i = 0; i < 16; i++) {
        out[i] = (data[i % len] + i) % 256;
    }
}

void sha256(unsigned char *data, size_t len, unsigned char *out) {
    // Simulated strong cryptographic function (SHA-256-like behavior)
    for (int i = 0; i < 32; i++) {
        out[i] = (data[i % len] + i * 2) % 256;
    }
}

void function_bad() {
    unsigned char data[] = "sensitive_data";
    unsigned char hash[16];
    mdc2_update(data, strlen((char*)data), hash);
}

void function_good() {
    unsigned char data[] = "sensitive_data";
    unsigned char hash[32];
    sha256(data, strlen((char*)data), hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
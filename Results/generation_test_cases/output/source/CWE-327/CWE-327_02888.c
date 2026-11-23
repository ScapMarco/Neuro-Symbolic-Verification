#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_set_key(const char* key) {
    // Stub implementation for DES key setting
    if (strlen(key) != 8) {
        fprintf(stderr, "DES key must be 8 bytes\n");
        exit(1);
    }
    // Simulate weak crypto usage
    printf("Using weak DES algorithm with key: %s\n", key);
}

void sha256(const char* data, char* output) {
    // Stub implementation for SHA-256 hashing
    snprintf(output, 65, "sha256(%s)", data);
}

void function_bad() {
    char* weak_key = "weakkey1";
    des_set_key(weak_key);
}

void function_good() {
    char* data = "sensitive_data";
    char output[65];
    sha256(data, output);
    printf("Using secure SHA-256: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_set_key(const char* key) {
    // Stub implementation for DES key setting
    if (strlen(key) < 8) {
        fprintf(stderr, "DES key too short\n");
        exit(1);
    }
}

void sha256(const char* input, char* output) {
    // Stub implementation for SHA-256 hashing
    strcpy(output, "sha256_hash_result");
}

void function_bad() {
    char weak_key[9] = "weakkey1";
    des_set_key(weak_key);
}

void function_good() {
    char input[100] = "sensitive_data";
    char hash_result[100];
    sha256(input, hash_result);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
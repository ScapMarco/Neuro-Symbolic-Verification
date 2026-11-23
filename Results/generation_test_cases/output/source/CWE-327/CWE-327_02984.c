#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_set_key_checked(const char* key) {
    // Stub implementation representing a weak cryptographic primitive
    printf("Using weak DES algorithm with key: %s\n", key);
}

void sha256(const char* input, char* output) {
    // Stub implementation representing a strong cryptographic primitive
    printf("Using strong SHA-256 algorithm with input: %s\n", input);
    strcpy(output, "sha256_hash_result");
}

void function_bad() {
    char weak_key[] = "weakkey123";
    des_set_key_checked(weak_key);
}

void function_good() {
    char input[] = "sensitive_data";
    char output[100];
    sha256(input, output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
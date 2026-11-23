#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void sha1(const char* input, char* output) {
    // Stub implementation for SHA1 - vulnerable cryptographic algorithm
    strcpy(output, "sha1_hash_of_data");
}

void sha256(const char* input, char* output) {
    // Stub implementation for SHA256 - secure cryptographic algorithm
    strcpy(output, "sha256_hash_of_data");
}

void function_bad() {
    char input[] = "sensitive_data";
    char output[100];
    sha1(input, output);
    printf("SHA1 output: %s\n", output);
}

void function_good() {
    char input[] = "sensitive_data";
    char output[100];
    sha256(input, output);
    printf("SHA256 output: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
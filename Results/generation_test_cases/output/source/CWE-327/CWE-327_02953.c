#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5_init(char* input, char* output) {
    // Simulate MD5 hash computation
    strcpy(output, "md5_hash_of_");
    strcat(output, input);
}

void sha256(char* input, char* output) {
    // Simulate SHA-256 hash computation
    strcpy(output, "sha256_hash_of_");
    strcat(output, input);
}

void function_bad() {
    char input[] = "sensitive_data";
    char output[100];
    md5_init(input, output);
    printf("MD5 result: %s\n", output);
}

void function_good() {
    char input[] = "sensitive_data";
    char output[100];
    sha256(input, output);
    printf("SHA-256 result: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
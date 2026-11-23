#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_encrypt2(const char* input, char* output) {
    // Weak DES encryption stub
    strcpy(output, "weak_encrypted_data");
}

void sha256(const char* input, char* output) {
    // Strong SHA-256 hashing stub
    strcpy(output, "strong_hashed_data");
}

void function_bad() {
    char input[] = "sensitive_data";
    char output[100];
    des_encrypt2(input, output);
    printf("Weak encryption result: %s\n", output);
}

void function_good() {
    char input[] = "sensitive_data";
    char output[100];
    sha256(input, output);
    printf("Strong hash result: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
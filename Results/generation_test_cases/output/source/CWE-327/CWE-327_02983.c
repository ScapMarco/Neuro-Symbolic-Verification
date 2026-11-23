#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_encrypt2(const char* input, char* output) {
    // Simulate a weak DES encryption
    for (int i = 0; i < strlen(input); i++) {
        output[i] = input[i] ^ 0x55;
    }
    output[strlen(input)] = '\0';
}

void sha256(const char* input, char* output) {
    // Simulate a strong SHA-256 hash
    strcpy(output, "sha256_");
    strcat(output, input);
    for (int i = 0; i < strlen(output); i++) {
        output[i] = output[i] + 1;
    }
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
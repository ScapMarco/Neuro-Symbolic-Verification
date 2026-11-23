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
    // Simulate SHA-256 hashing
    strcpy(output, "sha256_");
    strcat(output, input);
}

void function_bad() {
    char input[] = "secret_data";
    char output[256];
    des_encrypt2(input, output);
    printf("Weak encryption result: %s\n", output);
}

void function_good() {
    char input[] = "secret_data";
    char output[256];
    sha256(input, output);
    printf("Strong hash result: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
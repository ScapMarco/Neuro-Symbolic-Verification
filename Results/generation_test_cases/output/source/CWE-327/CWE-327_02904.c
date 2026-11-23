#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void mdc2_init(char *input, char *output) {
    // Simulate a weak cryptographic hash (MD5-like)
    for (int i = 0; i < 16; i++) {
        output[i] = input[i % strlen(input)] ^ i;
    }
}

void sha256(char *input, char *output) {
    // Simulate a strong cryptographic hash (SHA-256-like)
    for (int i = 0; i < 32; i++) {
        output[i] = input[i % strlen(input)] + i;
    }
}

void function_bad() {
    char input[] = "sensitive_data";
    char output[16];
    mdc2_init(input, output);
    printf("Weak hash result: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", output[i]);
    }
    printf("\n");
}

void function_good() {
    char input[] = "sensitive_data";
    char output[32];
    sha256(input, output);
    printf("Strong hash result: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", output[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
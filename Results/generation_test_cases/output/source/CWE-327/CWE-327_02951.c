#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2_init(char *input, char *output) {
    // Simulate a weak cryptographic hash (MD5-like)
    for (int i = 0; i < 16; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256(char *input, char *output) {
    // Simulate a strong cryptographic hash
    for (int i = 0; i < 32; i++) {
        output[i] = input[i] ^ 0xAA;
    }
}

void function_bad() {
    char input[] = "sensitive_data_123";
    char output[16];
    mdc2_init(input, output);
}

void function_good() {
    char input[] = "sensitive_data_123";
    char output[32];
    sha256(input, output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
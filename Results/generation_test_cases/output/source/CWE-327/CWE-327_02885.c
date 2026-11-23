#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_encrypt(char *input, char *output, int length) {
    // Simulate a weak RC2 encryption
    for (int i = 0; i < length; i++) {
        output[i] = input[i] ^ 0x55;
    }
}

void sha256(char *input, char *output, int length) {
    // Simulate a strong SHA-256 hash
    for (int i = 0; i < 32; i++) {
        output[i] = (i + length) % 256;
    }
}

void function_bad() {
    char data[] = "sensitive_data";
    char encrypted[15];
    rc2_encrypt(data, encrypted, strlen(data));
}

void function_good() {
    char data[] = "sensitive_data";
    char hash[32];
    sha256(data, hash, strlen(data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
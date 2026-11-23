#include <stdio.h>
#include <string.h>
#include <stdint.h>

void sha1(const char* input, uint8_t* output) {
    // Dummy implementation of SHA-1 for testing
    memset(output, 0, 20);
    for (int i = 0; i < strlen(input) && i < 20; i++) {
        output[i] = input[i];
    }
}

void sha256(const char* input, uint8_t* output) {
    // Dummy implementation of SHA-256 for testing
    memset(output, 0, 32);
    for (int i = 0; i < strlen(input) && i < 32; i++) {
        output[i] = input[i];
    }
}

void function_bad() {
    char data[] = "secret_data";
    uint8_t hash[20];
    sha1(data, hash);
}

void function_good() {
    char data[] = "secret_data";
    uint8_t hash[32];
    sha256(data, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
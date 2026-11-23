#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_set_key(unsigned char *key, int key_len) {
    // Stub implementation representing a weak cryptographic algorithm
    if (key_len < 5 || key_len > 128) {
        return;
    }
    // Simulate weak key processing
    for (int i = 0; i < key_len; i++) {
        key[i] = key[i] ^ 0x55;
    }
}

void sha256(unsigned char *input, int input_len, unsigned char *output) {
    // Stub implementation representing a strong cryptographic algorithm
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + 1);
    }
}

void function_bad() {
    unsigned char key[16] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10};
    rc2_set_key(key, 16);
}

void function_good() {
    unsigned char key[16] = {0x01, 0x02, 0x03, 0x04, 0x05, 0x06, 0x07, 0x08, 0x09, 0x0A, 0x0B, 0x0C, 0x0D, 0x0E, 0x0F, 0x10};
    unsigned char output[32];
    sha256(key, 16, output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
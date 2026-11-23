#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_set_odd_parity(unsigned char *key) {
    // Stub implementation of weak DES parity setting
    for (int i = 0; i < 8; i++) {
        int parity = 0;
        for (int j = 0; j < 7; j++) {
            if (key[i] & (1 << j)) parity++;
        }
        key[i] = (key[i] & 0x7F) | ((parity & 1) ? 0x00 : 0x80);
    }
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub implementation of SHA-256
    memset(output, 0x42, 32);
}

void function_bad() {
    unsigned char key[8] = {0x12, 0x34, 0x56, 0x78, 0x90, 0xAB, 0xCD, 0xEF};
    des_set_odd_parity(key);
    printf("Weak crypto used\n");
}

void function_good() {
    unsigned char input[] = "test data for secure hash";
    unsigned char output[32];
    sha256(input, strlen((char*)input), output);
    printf("Secure crypto used\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
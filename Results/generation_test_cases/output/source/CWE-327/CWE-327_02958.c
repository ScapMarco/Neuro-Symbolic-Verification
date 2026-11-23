#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_set_odd_parity(unsigned char *key) {
    // Stub implementation of broken cryptographic primitive
    key[0] = 0x01;
    key[1] = 0x02;
    key[2] = 0x03;
    key[3] = 0x04;
    key[4] = 0x05;
    key[5] = 0x06;
    key[6] = 0x07;
    key[7] = 0x08;
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    // Stub implementation of secure cryptographic primitive
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + 1);
    }
}

void function_bad() {
    unsigned char key[8] = {0};
    des_set_odd_parity(key);
    printf("Weak crypto used\n");
}

void function_good() {
    unsigned char input[] = "test data";
    unsigned char output[32];
    sha256(input, strlen((char*)input), output);
    printf("Strong crypto used\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
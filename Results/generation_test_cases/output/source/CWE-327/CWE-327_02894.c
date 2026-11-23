#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void rc2_decrypt(char *data, int length) {
    // Weak RC2 decryption stub
    for (int i = 0; i < length; i++) {
        data[i] ^= 0x55;
    }
}

void sha256(char *data, int length) {
    // Mock SHA-256 hash function
    for (int i = 0; i < length; i++) {
        data[i] = (data[i] + 0x10) & 0xFF;
    }
}

void function_bad() {
    char buffer[20] = "Hello, World!";
    rc2_decrypt(buffer, strlen(buffer));
}

void function_good() {
    char buffer[20] = "Hello, World!";
    sha256(buffer, strlen(buffer));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
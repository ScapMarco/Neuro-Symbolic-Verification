#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md4(const unsigned char *input, unsigned int length, unsigned char *output) {
    // Dummy implementation for MD4
    memset(output, 0, 16);
    if (length > 0) {
        output[0] = input[0];
        output[1] = input[1];
        output[2] = input[2];
        output[3] = input[3];
    }
}

void sha256(const unsigned char *input, unsigned int length, unsigned char *output) {
    // Dummy implementation for SHA256
    memset(output, 0, 32);
    if (length > 0) {
        output[0] = input[0];
        output[1] = input[1];
        output[2] = input[2];
        output[3] = input[3];
    }
}

void function_bad() {
    unsigned char data[] = "hello world";
    unsigned char result[16];
    md4(data, strlen((char*)data), result);
}

void function_good() {
    unsigned char data[] = "hello world";
    unsigned char result[32];
    sha256(data, strlen((char*)data), result);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
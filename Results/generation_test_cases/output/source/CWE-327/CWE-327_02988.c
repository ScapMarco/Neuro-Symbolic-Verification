#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void mdc2(const unsigned char *input, unsigned char *output, unsigned int *length) {
    // Weak cryptographic function stub
    memset(output, 0, 16);
    memcpy(output, input, (*length < 16) ? *length : 16);
}

void sha256(const unsigned char *input, unsigned char *output, unsigned int *length) {
    // Strong cryptographic function stub
    memset(output, 0, 32);
    memcpy(output, input, (*length < 32) ? *length : 32);
}

void function_bad() {
    unsigned char data[] = "sensitive_data";
    unsigned char hash[16];
    unsigned int len = strlen((char*)data);
    mdc2(data, hash, &len);
}

void function_good() {
    unsigned char data[] = "sensitive_data";
    unsigned char hash[32];
    unsigned int len = strlen((char*)data);
    sha256(data, hash, &len);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
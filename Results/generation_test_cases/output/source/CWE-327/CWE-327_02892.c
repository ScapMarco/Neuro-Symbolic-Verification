#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void ripemd160(const unsigned char *input, size_t len, unsigned char *output) {
    // Weak cryptographic hash function - stub implementation
    memset(output, 0x42, 20); // Dummy output
}

void sha256(const unsigned char *input, size_t len, unsigned char *output) {
    // Strong cryptographic hash function - stub implementation
    memset(output, 0x43, 32); // Dummy output
}

void function_bad() {
    unsigned char data[] = "test data for weak hash";
    unsigned char result[20];
    ripemd160(data, strlen((char*)data), result);
    // Use of broken cryptographic algorithm
}

void function_good() {
    unsigned char data[] = "test data for strong hash";
    unsigned char result[32];
    sha256(data, strlen((char*)data), result);
    // Use of strong cryptographic algorithm
}

int main() {
    function_bad();
    function_good();
    return 0;
}
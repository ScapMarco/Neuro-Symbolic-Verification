#include <stdio.h>
#include <string.h>
#include <stdlib.h>

// Weak cryptographic primitive sink function
void sha1_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Simulate weak SHA1 operation
    memset(digest, 0, 20);
    for (size_t i = 0; i < len && i < 20; i++) {
        digest[i] = data[i] ^ 0x55;
    }
}

// Strong cryptographic primitive sink function
void sha256_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Simulate strong SHA256 operation
    memset(digest, 0, 32);
    for (size_t i = 0; i < len && i < 32; i++) {
        digest[i] = data[i] ^ 0xAA;
    }
}

void function_bad() {
    unsigned char data[] = "test data for weak hash";
    unsigned char digest[20];
    
    // Using broken SHA1 algorithm
    sha1_final(digest, data, strlen((char*)data));
}

void function_good() {
    unsigned char data[] = "test data for strong hash";
    unsigned char digest[32];
    
    // Using secure SHA256 algorithm
    sha256_final(digest, data, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
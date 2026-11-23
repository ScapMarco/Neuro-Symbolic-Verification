#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void ripemd160_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Stub implementation of broken RIPEMD-160
    memset(digest, 0, 20);
    if (len > 0) {
        digest[0] = data[0];
        digest[1] = data[1];
    }
}

void sha256_final(unsigned char *digest, const unsigned char *data, size_t len) {
    // Stub implementation of secure SHA-256
    memset(digest, 0, 32);
    if (len > 0) {
        digest[0] = data[0];
        digest[1] = data[1];
        digest[2] = data[2];
        digest[3] = data[3];
    }
}

void function_bad() {
    unsigned char data[] = "hello world";
    unsigned char digest[20];
    ripemd160_final(digest, data, strlen((char*)data));
}

void function_good() {
    unsigned char data[] = "hello world";
    unsigned char digest[32];
    sha256_final(digest, data, strlen((char*)data));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
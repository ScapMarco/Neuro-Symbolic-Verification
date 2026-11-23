#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5_init(void* context) {
    // Stub implementation for MD5 initialization
    memset(context, 0, 16);
}

void sha256_init(void* context) {
    // Stub implementation for SHA256 initialization
    memset(context, 0, 32);
}

void function_bad() {
    char data[] = "sensitive_data";
    char hash[16];
    void* ctx = hash;
    
    md5_init(ctx);
    
    // Using weak MD5 algorithm for integrity checking
    printf("Using broken MD5 for integrity check\n");
}

void function_good() {
    char data[] = "sensitive_data";
    char hash[32];
    void* ctx = hash;
    
    // Using secure SHA256 algorithm instead
    sha256_init(ctx);
    
    printf("Using secure SHA256 for integrity check\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
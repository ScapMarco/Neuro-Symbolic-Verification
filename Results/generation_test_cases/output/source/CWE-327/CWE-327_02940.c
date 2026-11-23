#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void sha1_init(void* context) {
    // Stub implementation for SHA-1
    memset(context, 0, 20);
}

void sha256_init(void* context) {
    // Stub implementation for SHA-256
    memset(context, 0, 32);
}

void function_bad() {
    char data[] = "sensitive_data";
    char hash[20];
    
    sha1_init(hash);
    
    for (int i = 0; i < 20; i++) {
        hash[i] = data[i % strlen(data)] ^ (i & 0xFF);
    }
}

void function_good() {
    char data[] = "sensitive_data";
    char hash[32];
    
    sha256_init(hash);
    
    for (int i = 0; i < 32; i++) {
        hash[i] = data[i % strlen(data)] ^ (i & 0xFF);
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}
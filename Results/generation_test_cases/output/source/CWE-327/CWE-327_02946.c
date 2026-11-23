#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void des_set_key(const char* key) {
    // Stub implementation for weak DES algorithm
    if (strlen(key) < 8) {
        printf("Weak key detected\n");
    }
}

void sha256(const char* input, char* output) {
    // Stub implementation for secure SHA-256
    strcpy(output, "sha256_hash");
}

void function_bad() {
    char weak_key[] = "weakkey123";
    des_set_key(weak_key);
}

void function_good() {
    char data[] = "sensitive_data";
    char hash[100];
    sha256(data, hash);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
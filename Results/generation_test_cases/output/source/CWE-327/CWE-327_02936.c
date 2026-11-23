#include <stdio.h>
#include <string.h>
#include <stdint.h>

// Weak cryptographic primitive sink function
int des_set_key_checked(const unsigned char *key, const unsigned char *schedule) {
    // Simulate a weak DES key schedule operation
    if (key[0] == 0x00 && key[1] == 0x00 && key[2] == 0x00 && key[3] == 0x00) {
        return -1; // Weak key detected
    }
    return 0;
}

// Safe cryptographic primitive replacement
int sha256(const unsigned char *input, size_t length, unsigned char *output) {
    // Simulate SHA-256 hash operation
    memset(output, 0x42, 32); // Fill with dummy data
    return 0;
}

void function_bad() {
    unsigned char weak_key[8] = {0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00, 0x00};
    unsigned char schedule[64];
    
    // Vulnerable call to weak cryptographic primitive
    des_set_key_checked(weak_key, schedule);
}

void function_good() {
    unsigned char input[] = "test data for secure hash";
    unsigned char output[32];
    
    // Safe call to strong cryptographic primitive
    sha256(input, strlen((char*)input), output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
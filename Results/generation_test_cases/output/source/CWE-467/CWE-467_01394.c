#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[100];
    strcpy(buffer, "Initial ");
    char *ptr = buffer;
    strncat(ptr, input, sizeof(ptr)); // Vulnerable: sizeof(ptr) returns 8 on 64-bit
}

void function_good(char *input) {
    char buffer[100];
    strcpy(buffer, "Initial ");
    char *ptr = buffer;
    strncat(ptr, input, sizeof(buffer) - strlen(buffer) - 1); // Safe: uses actual buffer size
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
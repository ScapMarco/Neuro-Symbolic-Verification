#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[100];
    char *ptr = buffer;
    strncpy(ptr, input, sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
    memmove(buffer, ptr, sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
}

void function_good(char *input) {
    char buffer[100];
    char *ptr = buffer;
    strncpy(ptr, input, sizeof(buffer)); // Safe: sizeof(buffer) is 100
    memmove(buffer, ptr, sizeof(buffer)); // Safe: sizeof(buffer) is 100
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
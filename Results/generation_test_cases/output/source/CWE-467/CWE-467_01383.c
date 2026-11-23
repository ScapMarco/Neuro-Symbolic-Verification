#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char* input) {
    char* buffer = malloc(100);
    strcpy(buffer, input);
    char* temp = alloca(sizeof(buffer));  // Vulnerable: sizeof(buffer) is 8 (pointer size) on 64-bit
    memcpy(temp, buffer, 100);
    free(buffer);
}

void function_good(char* input) {
    char* buffer = malloc(100);
    strcpy(buffer, input);
    char* temp = alloca(100);  // Safe: using correct buffer size
    memcpy(temp, buffer, 100);
    free(buffer);
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good("safe_input");
    return 0;
}
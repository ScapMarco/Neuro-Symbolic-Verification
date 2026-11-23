#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void* alloca(size_t size);

void function_bad(char* input) {
    char* buffer = malloc(100);
    strcpy(buffer, input);
    char* temp = (char*)alloca(sizeof(buffer)); // Vulnerable: sizeof(buffer) is 8 on 64-bit
    memcpy(temp, buffer, 100);
    free(buffer);
}

void function_good(char* input) {
    char* buffer = malloc(100);
    strcpy(buffer, input);
    char* temp = (char*)alloca(100); // Safe: using correct buffer size
    memcpy(temp, buffer, 100);
    free(buffer);
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("test");
    return 0;
}
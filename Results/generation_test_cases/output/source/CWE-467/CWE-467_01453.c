#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void* malloc(size_t size);

void function_bad(char* input) {
    char* buffer = (char*)malloc(256);
    strcpy(buffer, input);
    char* ptr = buffer;
    char* result = (char*)malloc(sizeof(ptr)); // Vulnerable: sizeof(ptr) returns 8 on 64-bit
    strcpy(result, buffer);
    free(buffer);
    free(result);
}

void function_good(char* input) {
    char* buffer = (char*)malloc(256);
    strcpy(buffer, input);
    char* ptr = buffer;
    char* result = (char*)malloc(sizeof(buffer)); // Safe: sizeof(buffer) returns 256
    strcpy(result, buffer);
    free(buffer);
    free(result);
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good(argv[1]);
    } else {
        char* test = "test";
        function_bad(test);
        function_good(test);
    }
    return 0;
}
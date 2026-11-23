#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <alloca.h>

void function_bad(char* input) {
    char* buffer = (char*)malloc(100 * sizeof(char));
    strcpy(buffer, input);
    
    // Vulnerable: using sizeof on pointer instead of buffer size
    char* alloc_buffer = (char*)alloca(sizeof(buffer));
    strcpy(alloc_buffer, buffer);
    
    free(buffer);
}

void function_good(char* input) {
    char* buffer = (char*)malloc(100 * sizeof(char));
    strcpy(buffer, input);
    
    // Safe: using correct buffer size
    char* alloc_buffer = (char*)alloca(100);
    strcpy(alloc_buffer, buffer);
    
    free(buffer);
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
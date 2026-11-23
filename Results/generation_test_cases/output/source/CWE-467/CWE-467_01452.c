#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <alloca.h>

void function_bad(char* input) {
    char* buffer = (char*)malloc(100 * sizeof(char));
    strcpy(buffer, input);
    
    // Vulnerable: using sizeof on pointer instead of buffer size
    char* temp = (char*)alloca(sizeof(buffer));
    memcpy(temp, buffer, strlen(buffer) + 1);
    
    free(buffer);
}

void function_good(char* input) {
    char* buffer = (char*)malloc(100 * sizeof(char));
    strcpy(buffer, input);
    
    // Safe: using correct buffer size
    char* temp = (char*)alloca(100 * sizeof(char));
    memcpy(temp, buffer, strlen(buffer) + 1);
    
    free(buffer);
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
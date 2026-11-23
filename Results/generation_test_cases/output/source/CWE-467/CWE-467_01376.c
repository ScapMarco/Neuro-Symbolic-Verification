#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char *buffer = malloc(sizeof(char) * 100);
    strcpy(buffer, input);
    
    char *ptr = buffer;
    char *alloc = malloc(sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
    strcpy(alloc, "test");
    free(alloc);
    free(buffer);
}

void function_good(char *input) {
    char *buffer = malloc(sizeof(char) * 100);
    strcpy(buffer, input);
    
    char *ptr = buffer;
    char *alloc = malloc(sizeof(char) * 100); // Safe: using correct buffer size
    strcpy(alloc, "test");
    free(alloc);
    free(buffer);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good("safe_input");
    }
    return 0;
}
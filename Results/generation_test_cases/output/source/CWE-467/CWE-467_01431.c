#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <alloca.h>

void function_bad(char* input) {
    char* buffer = (char*)malloc(256);
    strcpy(buffer, input);
    
    char* stack_buffer = (char*)alloca(sizeof(buffer));
    strcpy(stack_buffer, buffer);
    
    free(buffer);
}

void function_good(char* input) {
    char* buffer = (char*)malloc(256);
    strcpy(buffer, input);
    
    char* stack_buffer = (char*)alloca(256);
    strcpy(stack_buffer, buffer);
    
    free(buffer);
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    
    function_bad(argv[1]);
    function_good("test");
    
    return 0;
}
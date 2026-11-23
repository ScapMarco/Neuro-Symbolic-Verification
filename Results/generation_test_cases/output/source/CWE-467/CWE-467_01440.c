#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <alloca.h>

void function_bad(char* input) {
    char* buffer = (char*)malloc(100);
    strcpy(buffer, input);
    
    char* temp = (char*)alloca(sizeof(buffer));
    strcpy(temp, buffer);
    
    free(buffer);
}

void function_good(char* input) {
    char* buffer = (char*)malloc(100);
    strcpy(buffer, input);
    
    char* temp = (char*)alloca(100);
    strcpy(temp, buffer);
    
    free(buffer);
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    
    function_bad(argv[1]);
    function_good("test");
    
    return 0;
}
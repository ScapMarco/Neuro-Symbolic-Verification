#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

int function_bad(wchar_t* input) {
    char buffer[10];
    int result;
    
    result = wctomb(buffer, *input);
    
    if (result == -1) {
        return -1;
    }
    
    printf("Converted character: %s\n", buffer);
    return 0;
}

int function_good(wchar_t* input) {
    char buffer[10];
    int result;
    
    if (input == NULL) {
        return -1;
    }
    
    result = wctomb(buffer, *input);
    
    if (result == -1) {
        return -1;
    }
    
    printf("Converted character: %s\n", buffer);
    return 0;
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    
    wchar_t* input = (wchar_t*)argv[1];
    function_bad(input);
    function_good(input);
    
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    wchar_t buffer[10];
    int result;
    
    result = swscanf(input, L"%ls", buffer);
    if (result == 1) {
        wprintf(L"Read: %ls\n", buffer);
    }
    return result;
}

int function_good(char *input) {
    wchar_t buffer[10];
    int result;
    
    result = swscanf(input, L"%9ls", buffer);
    if (result == 1) {
        wprintf(L"Read: %ls\n", buffer);
    }
    return result;
}

int main(int argc, char *argv[]) {
    char *input;
    
    if (argc > 1) {
        input = argv[1];
    } else {
        input = "hello world";
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
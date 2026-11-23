#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial ");
    wcsncat(buffer, input, sizeof(input));  // Vulnerable: sizeof(input) returns 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial ");
    wcsncat(buffer, input, sizeof(buffer) - wcslen(buffer) - 1);  // Safe: uses buffer size
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        return 1;
    }
    
    wchar_t* input = malloc(200 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 200);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
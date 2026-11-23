#include <stdio.h>
#include <wchar.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t* buffer = (wchar_t*)malloc(10 * sizeof(wchar_t));
    if (buffer == NULL) return;
    
    wmemmove(buffer, input, sizeof(input)); // Vulnerable: sizeof(input) is 8 on 64-bit
    
    free(buffer);
}

void function_good(wchar_t* input) {
    wchar_t* buffer = (wchar_t*)malloc(10 * sizeof(wchar_t));
    if (buffer == NULL) return;
    
    wmemmove(buffer, input, 10); // Safe: using correct size
    
    free(buffer);
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    
    wchar_t* input = (wchar_t*)malloc(10 * sizeof(wchar_t));
    if (input == NULL) return 1;
    
    mbstowcs(input, argv[1], 9);
    input[9] = L'\0';
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t* buffer = (wchar_t*)malloc(10 * sizeof(wchar_t));
    if (buffer == NULL) return;
    
    wmemmove(buffer, input, sizeof(input)); // Vulnerable: sizeof(input) returns 8 on 64-bit
    wprintf(L"Result: %ls\n", buffer);
    free(buffer);
}

void function_good(wchar_t* input) {
    wchar_t* buffer = (wchar_t*)malloc(10 * sizeof(wchar_t));
    if (buffer == NULL) return;
    
    wmemmove(buffer, input, 10); // Safe: using correct size
    wprintf(L"Result: %ls\n", buffer);
    free(buffer);
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    
    wchar_t* input = (wchar_t*)malloc((strlen(argv[1]) + 1) * sizeof(wchar_t));
    if (input == NULL) return 1;
    
    mbstowcs(input, argv[1], strlen(argv[1]) + 1);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
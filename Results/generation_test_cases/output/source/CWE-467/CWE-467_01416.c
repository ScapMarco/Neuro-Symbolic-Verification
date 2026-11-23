#include <stdio.h>
#include <wchar.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wmemset(buffer, L'A', 99);
    buffer[99] = L'\0';
    
    // Vulnerable code: using sizeof on pointer instead of buffer size
    wmemcmp(input, buffer, sizeof(input));
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wmemset(buffer, L'A', 99);
    buffer[99] = L'\0';
    
    // Safe code: using correct buffer size
    wmemcmp(input, buffer, sizeof(buffer) / sizeof(wchar_t));
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    
    wchar_t* input = (wchar_t*)malloc(100 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 100);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
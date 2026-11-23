#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wmemset(buffer, L'A', 99);
    buffer[99] = L'\0';
    
    // Vulnerable code: using sizeof on pointer instead of buffer size
    wmemmove(input, buffer, sizeof(buffer)); // This is correct
    wmemmove(input, buffer, sizeof(input)); // This is the vulnerability - sizeof(input) returns 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wmemset(buffer, L'B', 99);
    buffer[99] = L'\0';
    
    // Safe code: using correct buffer size
    wmemmove(input, buffer, sizeof(buffer));
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    
    wchar_t* input = (wchar_t*)malloc(100 * sizeof(wchar_t));
    if (!input) return 1;
    
    mbstowcs(input, argv[1], 99);
    input[99] = L'\0';
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
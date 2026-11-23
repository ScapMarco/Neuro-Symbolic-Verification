#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial");
    // Vulnerable: using sizeof on pointer instead of buffer size
    wcsncat(buffer, input, sizeof(input));
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial");
    // Safe: using correct buffer size
    wcsncat(buffer, input, sizeof(buffer) - wcslen(buffer) - 1);
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    
    wchar_t* wide_input = malloc(100 * sizeof(wchar_t));
    mbstowcs(wide_input, argv[1], 100);
    
    function_bad(wide_input);
    function_good(wide_input);
    
    free(wide_input);
    return 0;
}
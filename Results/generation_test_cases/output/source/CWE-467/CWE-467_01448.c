#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int wcpncpy(wchar_t *dest, const wchar_t *src, size_t n);

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wchar_t *ptr = buffer;
    // Vulnerable: using sizeof on pointer instead of buffer size
    wcpncpy(ptr, input, sizeof(ptr));
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    // Safe: using correct buffer size
    wcpncpy(buffer, input, sizeof(buffer) / sizeof(wchar_t));
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    
    wchar_t *input = (wchar_t*)malloc(200 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 200);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
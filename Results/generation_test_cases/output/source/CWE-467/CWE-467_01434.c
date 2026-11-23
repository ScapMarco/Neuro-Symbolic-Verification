#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void sink_wcsncpy(wchar_t *dest, const wchar_t *src, size_t size) {
    wcsncpy(dest, src, size);
    dest[size-1] = L'\0';
}

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wchar_t *ptr = buffer;
    // Vulnerable: using sizeof on pointer instead of buffer size
    wcsncpy(ptr, input, sizeof(ptr));
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    // Safe: using correct buffer size
    wcsncpy(buffer, input, sizeof(buffer) / sizeof(wchar_t));
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    
    wchar_t *input = malloc(100 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 100);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
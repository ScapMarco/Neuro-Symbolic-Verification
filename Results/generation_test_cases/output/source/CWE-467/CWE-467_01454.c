#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void wcsncpy(wchar_t *dest, const wchar_t *src, size_t num);

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wchar_t *ptr = buffer;
    wcsncpy(ptr, input, sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    wcsncpy(buffer, input, sizeof(buffer)); // Safe: sizeof(buffer) is 200
}

int main(int argc, char *argv[]) {
    wchar_t *input = L"test";
    if (argc > 1) {
        input = (wchar_t*)malloc(100 * sizeof(wchar_t));
        swprintf(input, 100, L"%s", argv[1]);
    }
    function_bad(input);
    function_good(input);
    if (argc > 1) {
        free(input);
    }
    return 0;
}
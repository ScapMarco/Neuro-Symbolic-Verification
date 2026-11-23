#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(const wchar_t* input) {
    wchar_t buffer[10];
    wmemcpy(buffer, input, 15);
    return wmemcmp(buffer, L"hello", 5);
}

int function_good(const wchar_t* input) {
    wchar_t buffer[10];
    size_t len = wcslen(input);
    if (len >= 10) len = 9;
    wmemcpy(buffer, input, len);
    buffer[len] = L'\0';
    return wmemcmp(buffer, L"hello", 5);
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    const wchar_t* input = (const wchar_t*)argv[1];
    function_bad(input);
    function_good(input);
    return 0;
}
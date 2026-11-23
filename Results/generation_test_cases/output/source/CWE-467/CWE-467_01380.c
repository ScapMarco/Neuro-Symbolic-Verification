#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wcsncpy(buffer, input, sizeof(buffer)); // Good: sizeof on array
    wcsncpy(buffer, input, sizeof(input)); // Vulnerable: sizeof on pointer
    wprintf(L"%ls\n", buffer);
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    size_t buffer_size = sizeof(buffer) / sizeof(buffer[0]);
    wcsncpy(buffer, input, buffer_size - 1);
    buffer[buffer_size - 1] = L'\0';
    wprintf(L"%ls\n", buffer);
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
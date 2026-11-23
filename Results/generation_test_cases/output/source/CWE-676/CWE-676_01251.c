#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial text: ");
    wcsncat(buffer, input, 100); 
    wprintf(L"Result: %ls\n", buffer);
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial text: ");
    size_t input_len = wcslen(input);
    size_t buffer_len = wcslen(buffer);
    if (input_len + buffer_len < 99) {
        wcsncat(buffer, input, input_len);
    } else {
        wcsncat(buffer, input, 99 - buffer_len);
    }
    wprintf(L"Result: %ls\n", buffer);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        wchar_t wide_input[100];
        mbstowcs(wide_input, argv[1], 100);
        function_bad(wide_input);
    } else {
        wchar_t default_input[] = L"Default input";
        function_bad(default_input);
    }
    function_good(L"Safe input");
    return 0;
}
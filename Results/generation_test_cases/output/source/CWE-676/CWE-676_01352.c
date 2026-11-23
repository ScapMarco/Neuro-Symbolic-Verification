#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial text: ");
    wcscat(buffer, input);
    wprintf(L"Result: %ls\n", buffer);
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial text: ");
    size_t input_len = wcslen(input);
    size_t buffer_len = wcslen(buffer);
    if (input_len + buffer_len < 99) {
        wcscat(buffer, input);
        wprintf(L"Result: %ls\n", buffer);
    } else {
        wprintf(L"Input too long\n");
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        wchar_t wide_input[200];
        mbstowcs(wide_input, argv[1], 200);
        function_bad(wide_input);
    } else {
        function_bad(L"");
    }
    function_good(L"Safe input");
    return 0;
}
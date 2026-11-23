#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, input);
    size_t len = wcslen(buffer);
    wprintf(L"Length: %zu\n", len);
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    size_t input_len = wcslen(input);
    if (input_len < 99) {
        wcscpy(buffer, input);
        size_t len = wcslen(buffer);
        wprintf(L"Length: %zu\n", len);
    } else {
        wprintf(L"Input too long\n");
    }
}

int main(int argc, char* argv[]) {
    if (argc > 1) {
        wchar_t* wide_input = malloc(1000 * sizeof(wchar_t));
        mbstowcs(wide_input, argv[1], 1000);
        function_bad(wide_input);
        function_good(wide_input);
        free(wide_input);
    }
    return 0;
}
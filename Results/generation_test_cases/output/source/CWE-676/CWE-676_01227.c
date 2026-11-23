#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial text: ");
    wcsncat(buffer, input, 100); 
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    wcscpy(buffer, L"Initial text: ");
    size_t input_len = wcslen(input);
    size_t buffer_len = wcslen(buffer);
    if (input_len < 100 - buffer_len) {
        wcsncat(buffer, input, input_len);
    } else {
        wcsncat(buffer, input, 100 - buffer_len - 1);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    wchar_t *wide_input = malloc(200 * sizeof(wchar_t));
    mbstowcs(wide_input, argv[1], 200);
    
    function_bad(wide_input);
    function_good(wide_input);
    
    free(wide_input);
    return 0;
}
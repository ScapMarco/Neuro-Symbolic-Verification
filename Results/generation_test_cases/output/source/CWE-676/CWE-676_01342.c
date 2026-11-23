#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void function_bad(wchar_t *input) {
    wchar_t buffer[10];
    wmemmove(buffer, input, 15); 
    wprintf(L"Result: %ls\n", buffer);
}

void function_good(wchar_t *input) {
    wchar_t buffer[10];
    size_t len = wcslen(input);
    if (len < 10) {
        wmemmove(buffer, input, len + 1);
        wprintf(L"Result: %ls\n", buffer);
    } else {
        wmemmove(buffer, input, 9);
        buffer[9] = L'\0';
        wprintf(L"Result: %ls\n", buffer);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    wchar_t *wide_input = malloc(30 * sizeof(wchar_t));
    mbstowcs(wide_input, argv[1], 30);
    
    function_bad(wide_input);
    function_good(wide_input);
    
    free(wide_input);
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void function_bad(wchar_t *input) {
    wchar_t buffer[10];
    wmemmove(buffer, input, 15); 
}

void function_good(wchar_t *input) {
    wchar_t buffer[10];
    size_t len = wcslen(input);
    if (len < 10) {
        wmemmove(buffer, input, len + 1);
    } else {
        wmemmove(buffer, input, 9);
        buffer[9] = L'\0';
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    wchar_t *input = (wchar_t *)malloc(20 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 20);
    function_bad(input);
    function_good(input);
    free(input);
    return 0;
}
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
    if (argc > 1) {
        function_bad(argv[1]);
    }
    function_good(L"safe");
    return 0;
}
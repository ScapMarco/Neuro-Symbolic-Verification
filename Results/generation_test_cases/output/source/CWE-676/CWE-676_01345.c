#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[10];
    wmemcpy(buffer, input, 15); 
    wprintf(L"%ls\n", buffer);
}

void function_good(wchar_t* input) {
    wchar_t buffer[10];
    size_t len = wcslen(input);
    if (len < 10) {
        wmemcpy(buffer, input, len);
        buffer[len] = L'\0';
    } else {
        wmemcpy(buffer, input, 9);
        buffer[9] = L'\0';
    }
    wprintf(L"%ls\n", buffer);
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(L"safe input");
    return 0;
}
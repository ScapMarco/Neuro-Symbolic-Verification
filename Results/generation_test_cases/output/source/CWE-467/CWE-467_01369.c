#include <stdio.h>
#include <wchar.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wmemcpy(buffer, input, sizeof(input)); // Vulnerable: sizeof(input) returns 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    size_t input_len = wcslen(input);
    if (input_len < 100) {
        wmemcpy(buffer, input, input_len + 1); // Safe: using actual input length
    }
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
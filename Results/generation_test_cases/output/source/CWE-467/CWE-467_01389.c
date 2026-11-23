#include <stdio.h>
#include <wchar.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wmemcpy(buffer, input, sizeof(input)); // Vulnerable: sizeof(input) is 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    size_t input_len = wcslen(input);
    if (input_len < 100) {
        wmemcpy(buffer, input, input_len); // Safe: using actual input length
    }
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        wchar_t* test_input = L"test";
        function_bad(test_input);
    }
    function_good(L"safe_input");
    return 0;
}
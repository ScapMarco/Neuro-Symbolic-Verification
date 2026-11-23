#include <stdio.h>
#include <wchar.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wmemcpy(buffer, input, sizeof(buffer)); // Correct usage
    wmemcmp(buffer, input, sizeof(input));  // Vulnerable: sizeof(input) is 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wmemcpy(buffer, input, sizeof(buffer)); // Correct usage
    wmemcmp(buffer, input, 100);            // Correct usage: hardcoded buffer size
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
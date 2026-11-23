#include <stdio.h>
#include <wchar.h>
#include <stdlib.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wmemcpy(buffer, input, sizeof(buffer)); // Good: using sizeof on array
    wchar_t* ptr = buffer;
    wmemcmp(ptr, L"test", sizeof(ptr)); // Vulnerable: sizeof on pointer evaluates to 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wmemcpy(buffer, input, sizeof(buffer));
    wchar_t* ptr = buffer;
    wmemcmp(ptr, L"test", 4); // Good: correct size
}

int main(int argc, char* argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
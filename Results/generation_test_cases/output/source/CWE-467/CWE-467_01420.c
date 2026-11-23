#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int wcpncpy(wchar_t *dest, const wchar_t *src, size_t n);

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wchar_t *ptr = buffer;
    (void)wcpncpy(ptr, input, sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    (void)wcpncpy(buffer, input, sizeof(buffer)); // Safe: sizeof(buffer) is 200
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    wchar_t *input = (wchar_t *)argv[1];
    function_bad(input);
    function_good(input);
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

int wcpncpy(wchar_t *dest, const wchar_t *src, size_t n);

void function_bad(wchar_t *input) {
    wchar_t buffer[100];
    wchar_t *ptr = buffer;
    wcpncpy(ptr, input, sizeof(ptr));  // Vulnerable: sizeof(ptr) returns 8 on 64-bit
}

void function_good(wchar_t *input) {
    wchar_t buffer[100];
    wcpncpy(buffer, input, sizeof(buffer));  // Safe: sizeof(buffer) returns 100*sizeof(wchar_t)
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
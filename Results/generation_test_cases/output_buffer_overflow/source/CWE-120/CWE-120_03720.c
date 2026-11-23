#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size by far and will cause a buffer overflow when copied.";
    strncpy(dest, src, sizeof(dest)); // Vulnerable: copying more than dest can hold
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size by far and will cause a buffer overflow when copied.";
    strncpy(dest, src, sizeof(dest) - 1); // Safe: leaving room for null terminator
}

int main() {
    function_bad();
    function_good();
    return 0;
}
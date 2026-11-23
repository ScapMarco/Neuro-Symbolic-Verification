#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[10];
    char src[] = "This is a long string for testing";
    strncpy(dest, src, 15);  // Writing 15 bytes into 10-byte buffer
}

void function_good() {
    char dest[10];
    char src[] = "This is a long string for testing";
    strncpy(dest, src, 9);  // Writing 9 bytes into 10-byte buffer (leaving space for null terminator)
}

int main() {
    function_bad();
    function_good();
    return 0;
}
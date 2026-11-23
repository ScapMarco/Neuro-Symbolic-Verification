#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size by far and will cause a buffer overflow when copied.";
    strncpy(dest, src, 100);  // Vulnerable: copying more than destination can hold
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size by far and will cause a buffer overflow when copied.";
    strncpy(dest, src, 49);  // Safe: ensuring we don't exceed buffer size
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50] = "Hello";
    char src[60] = " World! This is a very long string that exceeds the destination buffer size.";
    strncat(dest, src, 60);  // Vulnerable: src is larger than dest
}

void function_good() {
    char dest[50] = "Hello";
    char src[60] = " World! This is a very long string that exceeds the destination buffer size.";
    strncat(dest, src, 49);  // Safe: src fits within dest
}

int main() {
    function_bad();
    function_good();
    return 0;
}
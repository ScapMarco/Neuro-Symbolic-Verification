#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50] = "Hello";
    char src[60] = " World! This is a very long string that exceeds the destination buffer size.";
    strncat(dest, src, 60);
}

void function_good() {
    char dest[50] = "Hello";
    char src[60] = " World! This is a very long string that exceeds the destination buffer size.";
    strncat(dest, src, 49);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
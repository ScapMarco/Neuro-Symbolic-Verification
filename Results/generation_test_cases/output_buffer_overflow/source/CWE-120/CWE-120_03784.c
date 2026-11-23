#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly and will cause a buffer overflow when copied.";
    memcpy(dest, src, sizeof(src));
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly and will cause a buffer overflow when copied.";
    memcpy(dest, src, 49);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
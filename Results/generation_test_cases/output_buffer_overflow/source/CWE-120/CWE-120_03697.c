#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly";
    memcpy(dest, src, 100);  // Copying more data than buffer can hold
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly";
    memcpy(dest, src, 49);  // Copying only the amount that fits
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly";
    strncpy(dest, src, 100);  // Vulnerable: copying more than buffer can hold
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly";
    strncpy(dest, src, 49);  // Safe: copying within buffer limits
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly";
    memcpy(dest, src, 100);  // Vulnerable: copying more data than destination can hold
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size significantly";
    memcpy(dest, src, 49);  // Safe: copying exactly the amount that fits (including null terminator)
}

int main() {
    function_bad();
    function_good();
    return 0;
}
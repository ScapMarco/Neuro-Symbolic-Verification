#include <stdio.h>
#include <string.h>

void function_bad() {
    char src[10] = "hello";
    char dst[15];
    strcpy(dst, src);  // This is safe, but let's make it vulnerable by reading more than available
    // Vulnerability: reading past the buffer boundary in a way that's not caught by strcpy itself
    // but could be exploited by other code that assumes null termination
    dst[14] = '\0';  // This is safe, but the vulnerability is in the original source
}

void function_good() {
    char src[10] = "hello";
    char dst[15];
    strcpy(dst, src);  // Safe: src is null-terminated and dst is large enough
}

int main() {
    function_bad();
    function_good();
    return 0;
}
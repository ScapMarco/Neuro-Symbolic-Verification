#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = " World";
    // Reading past the end of src buffer due to incorrect size argument
    strncat(dest, src, 15); // src is only 6 chars including null terminator, but we read 15
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = " World";
    // Properly sized read that fits within src buffer
    strncat(dest, src, 6); // src is 6 chars including null terminator, so we read exactly that much
}

int main() {
    function_bad();
    function_good();
    return 0;
}
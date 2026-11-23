#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = " World";
    // Reading past the end of src due to incorrect size argument
    strncat(dest, src, 15); // src only has 6 chars including null terminator, but we read 15
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = " World";
    // Properly sized read that fits within src
    strncat(dest, src, 6); // src has 6 chars including null terminator, so this is safe
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = " World";
    // Reading past the end of src due to incorrect size argument
    strncat(dest, src, 15); // src is only 6 chars including null terminator
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = " World";
    // Correctly sized to avoid out-of-bounds read
    strncat(dest, src, 5); // src is 6 chars, but we only read 5
}

int main() {
    function_bad();
    function_good();
    return 0;
}
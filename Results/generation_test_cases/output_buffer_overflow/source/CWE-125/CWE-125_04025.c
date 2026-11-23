#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is not null-terminated, and we're reading more than src length
    strncat(dest, src, 15);  // This will read past the end of src
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is null-terminated and we're reading within bounds
    strncat(dest, src, 5);  // This will read exactly the string length
}

int main() {
    function_bad();
    function_good();
    return 0;
}
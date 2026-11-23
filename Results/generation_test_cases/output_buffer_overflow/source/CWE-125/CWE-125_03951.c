#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is not null-terminated, and we're reading more than available
    strncat(dest, src, 10);  // Reads past end of src
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is null-terminated and we're reading within bounds
    strncat(dest, src, 5);  // Reads exactly 5 chars from src
}

int main() {
    function_bad();
    function_good();
    return 0;
}
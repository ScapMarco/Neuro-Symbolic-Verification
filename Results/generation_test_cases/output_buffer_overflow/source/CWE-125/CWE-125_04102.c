#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is not null-terminated, and we're reading more than src contains
    strncat(dest, src, 15);  // Reading past end of src
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = "World";
    src[5] = '\0';  // Properly null-terminate src
    strncat(dest, src, 5);  // Reading exactly the size of src
}

int main() {
    function_bad();
    function_good();
    return 0;
}
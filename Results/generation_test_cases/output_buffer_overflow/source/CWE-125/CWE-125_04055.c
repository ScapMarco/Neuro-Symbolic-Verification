#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is not null-terminated, and we're reading more than src size
    strncat(dest, src, 15);  // Reading 15 bytes from src which only has 5 bytes + null
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = "World";
    // src is null-terminated and we're reading within bounds
    strncat(dest, src, 5);  // Reading exactly 5 bytes from src
}

int main() {
    function_bad();
    function_good();
    return 0;
}
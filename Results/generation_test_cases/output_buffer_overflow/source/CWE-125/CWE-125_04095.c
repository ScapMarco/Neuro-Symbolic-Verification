#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = " World";
    strncat(dest, src, 10);  // Reads past the end of src
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = " World";
    strncat(dest, src, 6);   // Reads exactly the size of src
}

int main() {
    function_bad();
    function_good();
    return 0;
}
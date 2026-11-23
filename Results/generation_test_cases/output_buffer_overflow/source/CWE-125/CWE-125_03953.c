#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20] = "Hello";
    char src[10] = " World";
    strcat(dest, src); 
}

void function_good() {
    char dest[20] = "Hello";
    char src[10] = " World";
    src[5] = '\0';
    strcat(dest, src); 
}

int main() {
    function_bad();
    function_good();
    return 0;
}
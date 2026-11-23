#include <string.h>
#include <stdio.h>

void function_bad() {
    char src[10] = "hello";
    char dest[10];
    strncpy(dest, src, 15); // Writing beyond buffer bounds
}

void function_good() {
    char src[10] = "hello";
    char dest[10];
    strncpy(dest, src, 9); // Writing exactly to buffer bounds
}

int main() {
    function_bad();
    function_good();
    return 0;
}
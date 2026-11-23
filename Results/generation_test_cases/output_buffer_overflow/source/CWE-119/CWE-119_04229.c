#include <string.h>
#include <stdio.h>

void function_bad() {
    char src[] = "This is a test string";
    char dest[10];
    strncpy(dest, src, 20); // Writing beyond buffer bounds
}

void function_good() {
    char src[] = "This is a test string";
    char dest[10];
    strncpy(dest, src, 9); // Writing within buffer bounds
}

int main() {
    function_bad();
    function_good();
    return 0;
}
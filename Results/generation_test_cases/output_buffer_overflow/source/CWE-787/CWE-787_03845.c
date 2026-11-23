#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 10);  // Writing 10 chars into buffer of size 10, overflows
}

void function_good() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 4);   // Writing 4 chars into buffer of size 10, fits
}

int main() {
    function_bad();
    function_good();
    return 0;
}
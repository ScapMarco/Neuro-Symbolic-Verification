#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50] = "Hello";
    char src[60] = " World!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!";
    strncat(dest, src, 50);
}

void function_good() {
    char dest[50] = "Hello";
    char src[60] = " World!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!";
    strncat(dest, src, 45);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
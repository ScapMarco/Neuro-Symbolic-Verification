#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50] = "Hello";
    char src[60] = " World!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!";
    strncat(dest, src, 59);
}

void function_good() {
    char dest[50] = "Hello";
    char src[60] = " World!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!";
    strncat(dest, src, 44);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
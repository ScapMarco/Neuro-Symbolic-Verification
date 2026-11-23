#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[10];
    char src[5] = "hello";
    strncpy(dest, src, 10);  // Reading 10 bytes from src which only has 5 bytes
}

void function_good() {
    char dest[10];
    char src[10] = "hello";
    strncpy(dest, src, 9);  // Reading 9 bytes from src which has 10 bytes including null terminator
}

int main() {
    function_bad();
    function_good();
    return 0;
}
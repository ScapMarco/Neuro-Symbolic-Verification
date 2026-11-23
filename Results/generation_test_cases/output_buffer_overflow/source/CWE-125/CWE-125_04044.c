#include <string.h>
#include <stdio.h>

void function_bad() {
    char src[10] = "hello";
    char dst[15];
    strncpy(dst, src, 15);  // Reading 15 bytes from src which only has 5 bytes + null terminator
}

void function_good() {
    char src[10] = "hello";
    char dst[15];
    strncpy(dst, src, 10);  // Reading exactly 10 bytes (including null terminator) from src
}

int main() {
    function_bad();
    function_good();
    return 0;
}
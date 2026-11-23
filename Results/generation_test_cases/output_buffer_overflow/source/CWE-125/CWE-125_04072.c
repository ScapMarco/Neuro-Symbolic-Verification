#include <stdio.h>
#include <string.h>

void function_bad() {
    char src[10] = "hello";
    char dst[15];
    memcpy(dst, src, 15);  // Reading 15 bytes from a 10-byte buffer
}

void function_good() {
    char src[10] = "hello";
    char dst[15];
    memcpy(dst, src, 10);  // Reading 10 bytes from a 10-byte buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
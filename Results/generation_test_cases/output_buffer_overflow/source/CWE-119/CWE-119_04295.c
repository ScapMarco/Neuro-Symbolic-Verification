#include <string.h>
#include <stdio.h>

void function_bad() {
    char src[10] = "hello";
    char dst[10];
    memcpy(dst, src, 15);  // Writing 15 bytes into a 10-byte buffer
}

void function_good() {
    char src[10] = "hello";
    char dst[10];
    memcpy(dst, src, 10);  // Writing 10 bytes into a 10-byte buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
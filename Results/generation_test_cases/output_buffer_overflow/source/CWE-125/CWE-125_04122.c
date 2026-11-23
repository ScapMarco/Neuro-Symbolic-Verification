#include <stdio.h>
#include <string.h>

void function_bad() {
    char src[10] = "hello";
    char dst[15];
    strncpy(dst, src, 15);  // Reading 15 bytes from a 5-byte source (plus null terminator)
    printf("Bad result: %s\n", dst);
}

void function_good() {
    char src[10] = "hello";
    char dst[15];
    strncpy(dst, src, 10);  // Reading 10 bytes from a 5-byte source (plus null terminator)
    printf("Good result: %s\n", dst);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
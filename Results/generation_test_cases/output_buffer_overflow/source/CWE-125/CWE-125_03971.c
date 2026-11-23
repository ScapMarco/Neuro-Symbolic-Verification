#include <stdio.h>
#include <string.h>

void function_bad() {
    char src[10] = "hello";
    char dst[15];
    strncpy(dst, src, 15); 
    printf("Bad: %s\n", dst);
}

void function_good() {
    char src[10] = "hello";
    char dst[15];
    strncpy(dst, src, 10); 
    printf("Good: %s\n", dst);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
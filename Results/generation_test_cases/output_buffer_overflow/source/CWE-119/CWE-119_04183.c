#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char src[10] = "world";
    strncat(buffer, src, 10); // Buffer overflow: 10 chars + null terminator = 11, but buffer is only 10 chars
}

void function_good() {
    char buffer[10] = "hello";
    char src[10] = "world";
    strncat(buffer, src, 9); // Safe: 9 chars + null terminator = 10, fits in 10-char buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
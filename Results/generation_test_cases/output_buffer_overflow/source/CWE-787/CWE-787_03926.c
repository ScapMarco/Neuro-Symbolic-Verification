#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char *src = " world";
    strncat(buffer, src, 10);  // Writes past the end of buffer
}

void function_good() {
    char buffer[10] = "hello";
    char *src = " world";
    strncat(buffer, src, 4);  // Writes within the bounds of buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
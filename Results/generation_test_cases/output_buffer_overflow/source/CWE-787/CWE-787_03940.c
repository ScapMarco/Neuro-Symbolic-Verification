#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 10);  // Writing past the end of buffer
}

void function_good() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 4);   // Writing within the bounds of buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
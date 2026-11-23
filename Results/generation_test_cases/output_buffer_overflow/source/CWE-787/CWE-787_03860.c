#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 10);  // Writing 10 chars plus null terminator exceeds buffer size
}

void function_good() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 4);   // Writing 4 chars plus null terminator fits buffer size
}

int main() {
    function_bad();
    function_good();
    return 0;
}
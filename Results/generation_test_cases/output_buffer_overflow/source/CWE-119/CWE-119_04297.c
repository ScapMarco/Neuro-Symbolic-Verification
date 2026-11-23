#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 10); // Writing 10 chars + null terminator = 11 chars, but buffer is only 10 chars
}

void function_good() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 9); // Writing 9 chars + null terminator = 10 chars, fits in 10 char buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
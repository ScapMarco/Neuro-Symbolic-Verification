#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 10);  // Buffer overflow: 10 chars + null terminator = 11, but buffer only has 10 chars
}

void function_good() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 9);   // Safe: 9 chars + null terminator = 10, fits exactly in buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
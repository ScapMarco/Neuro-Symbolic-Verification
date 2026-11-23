#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 10); // Buffer overflow: 10 chars + null terminator exceeds buffer size
}

void function_good() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 4); // Safe: 5 chars + 4 chars + null terminator fits in buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
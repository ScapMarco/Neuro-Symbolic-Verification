#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char *src = "world";
    strncat(buffer, src, 10);  // Writing 10 chars + null terminator = 11 bytes, but buffer only has 10 bytes
}

void function_good() {
    char buffer[10] = "hello";
    char *src = "world";
    strncat(buffer, src, 4);  // Writing 4 chars + null terminator = 5 bytes, buffer has 10 bytes
}

int main() {
    function_bad();
    function_good();
    return 0;
}
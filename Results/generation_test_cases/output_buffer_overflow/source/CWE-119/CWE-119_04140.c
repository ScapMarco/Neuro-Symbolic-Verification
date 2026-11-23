#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 10);  // This will overflow buffer
}

void function_good() {
    char buffer[10] = "hello";
    char source[10] = "world";
    strncat(buffer, source, 4);  // This will fit in buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
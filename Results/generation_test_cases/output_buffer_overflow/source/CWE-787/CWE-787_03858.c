#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[] = "world";
    strncat(buffer, source, 15); // Writing past the end of buffer
}

void function_good() {
    char buffer[10] = "hello";
    char source[] = "world";
    strncat(buffer, source, 4); // Writing within the bounds of buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
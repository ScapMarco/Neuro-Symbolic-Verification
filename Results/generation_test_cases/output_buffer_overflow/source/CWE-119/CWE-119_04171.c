#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[] = " world!";
    strncat(buffer, source, 7);  // Writes beyond buffer bounds
}

void function_good() {
    char buffer[10] = "hello";
    char source[] = " world!";
    strncat(buffer, source, 4);  // Fits within buffer bounds
}

int main() {
    function_bad();
    function_good();
    return 0;
}
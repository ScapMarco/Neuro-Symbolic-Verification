#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[15] = " world!!!";
    strncat(buffer, source, 10);  // Writes beyond buffer bounds
}

void function_good() {
    char buffer[10] = "hello";
    char source[15] = " world!!!";
    strncat(buffer, source, 4);  // Fits within buffer bounds
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>

void function_bad() {
    char buffer[10];
    scanf("%9s", buffer);  // Reads 9 chars + null terminator, but buffer is only 10 chars
    buffer[10] = 'X';      // Writes outside buffer bounds
}

void function_good() {
    char buffer[10];
    scanf("%9s", buffer);  // Reads 9 chars + null terminator, fits in 10 char buffer
    buffer[9] = 'X';       // Writes at buffer boundary, safe
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10];
    char source[] = "This is a long string";
    strncpy(buffer, source, 15); // Writes beyond buffer bounds
    printf("Buffer: %s\n", buffer);
}

void function_good() {
    char buffer[10];
    char source[] = "This is a long string";
    strncpy(buffer, source, 9); // Writes exactly within buffer bounds
    buffer[9] = '\0'; // Ensure null termination
    printf("Buffer: %s\n", buffer);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
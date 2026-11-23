#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10];
    char source[] = "This is a long string for testing";
    strncpy(buffer, source, 15); // Writing 15 bytes into 10-byte buffer
    buffer[10] = '\0'; // This is safe, but the strncpy already wrote past the buffer
}

void function_good() {
    char buffer[10];
    char source[] = "This is a long string for testing";
    strncpy(buffer, source, 9); // Writing 9 bytes into 10-byte buffer, leaving space for terminator
    buffer[9] = '\0';
}

int main() {
    function_bad();
    function_good();
    return 0;
}
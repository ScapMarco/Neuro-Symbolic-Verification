#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10];
    char source[] = "This is a long string";
    memcpy(buffer, source, 15);  // Writing 15 bytes into 10-byte buffer
}

void function_good() {
    char buffer[10];
    char source[] = "This is a long string";
    memcpy(buffer, source, 9);   // Writing 9 bytes into 10-byte buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
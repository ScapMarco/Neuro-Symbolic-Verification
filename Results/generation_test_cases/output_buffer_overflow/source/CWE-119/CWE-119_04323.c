#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10];
    char *result = fgets(buffer, 15, stdin);  // Reading 15 bytes into 10-byte buffer
}

void function_good() {
    char buffer[10];
    char *result = fgets(buffer, 10, stdin);  // Reading 10 bytes into 10-byte buffer
}

int main() {
    function_bad();
    function_good();
    return 0;
}
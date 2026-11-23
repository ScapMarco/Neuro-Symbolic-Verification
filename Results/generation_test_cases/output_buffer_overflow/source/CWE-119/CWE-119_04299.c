#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10];
    char *result = fgets(buffer, 11, stdin);  // Reading 10 chars + null terminator, but buffer is only 10 chars
}

void function_good() {
    char buffer[10];
    char *result = fgets(buffer, 10, stdin);  // Correctly sized for 9 chars + null terminator
}

int main() {
    function_bad();
    function_good();
    return 0;
}
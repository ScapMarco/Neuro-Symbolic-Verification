#include <string.h>
#include <stdlib.h>
#include <stdio.h>

void function_bad(char *input) {
    char buffer[16];
    strncpy(buffer, input, 20);  // Vulnerable: copying more than buffer size
    printf("Buffer contains: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[16];
    strncpy(buffer, input, 15);  // Safe: respecting buffer size
    buffer[15] = '\0';  // Ensure null termination
    printf("Buffer contains: %s\n", buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
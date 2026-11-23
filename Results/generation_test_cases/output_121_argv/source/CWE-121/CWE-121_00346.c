#include <string.h>
#include <stdlib.h>
#include <stdio.h>

void function_bad(char *input) {
    char buffer[16];
    strncpy(buffer, input, 20);  // Buffer overflow: 20 bytes copied into 16-byte buffer
    printf("Buffer contents: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[16];
    strncpy(buffer, input, 15);  // Safe: max 15 bytes copied to leave room for null terminator
    buffer[15] = '\0';  // Ensure null termination
    printf("Buffer contents: %s\n", buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
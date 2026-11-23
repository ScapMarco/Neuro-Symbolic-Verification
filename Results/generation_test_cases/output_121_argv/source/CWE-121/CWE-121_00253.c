#include <string.h>
#include <stdio.h>

void function_bad(char *input) {
    char buffer[16];
    strncpy(buffer, input, 20);  // Copy more than buffer size
    printf("Buffer contains: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[16];
    strncpy(buffer, input, 15);  // Copy at most 15 chars to leave room for null terminator
    buffer[15] = '\0';  // Ensure null termination
    printf("Buffer contains: %s\n", buffer);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good(argv[1]);
    }
    return 0;
}
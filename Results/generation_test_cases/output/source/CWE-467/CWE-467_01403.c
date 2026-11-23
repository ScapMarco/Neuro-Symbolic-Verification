#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char *buffer = malloc(100);
    if (buffer == NULL) return;
    strcpy(buffer, "test data");
    memcpy(input, buffer, sizeof(buffer)); // Vulnerable: sizeof(buffer) returns 8 on 64-bit
    free(buffer);
}

void function_good(char *input) {
    char *buffer = malloc(100);
    if (buffer == NULL) return;
    strcpy(buffer, "test data");
    memcpy(input, buffer, 100); // Safe: using correct buffer size
    free(buffer);
}

int main(int argc, char *argv[]) {
    char *input = malloc(150);
    if (input == NULL) return 1;
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default");
    }
    function_good(input);
    free(input);
    return 0;
}
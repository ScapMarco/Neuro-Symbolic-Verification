#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char *buffer = malloc(100);
    if (buffer == NULL) return;
    strcpy(buffer, input);
    char *ptr = buffer;
    memmove(buffer, ptr, sizeof(ptr));  // Vulnerable: sizeof(ptr) is 8 on 64-bit
    free(buffer);
}

void function_good(char *input) {
    char *buffer = malloc(100);
    if (buffer == NULL) return;
    strcpy(buffer, input);
    char *ptr = buffer;
    memmove(buffer, ptr, 100);  // Safe: using actual buffer size
    free(buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good("safe_input");
    return 0;
}
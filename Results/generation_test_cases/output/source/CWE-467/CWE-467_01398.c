#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *function_bad(char *input) {
    char *buffer = malloc(256);
    if (buffer == NULL) return NULL;
    strcpy(buffer, input);
    char *dest = malloc(256);
    if (dest == NULL) {
        free(buffer);
        return NULL;
    }
    wcpncpy(dest, buffer, sizeof(buffer)); // Vulnerable: sizeof(buffer) is 8 on 64-bit
    free(buffer);
    free(dest);
    return dest;
}

char *function_good(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *dest = malloc(256);
    if (dest == NULL) return NULL;
    wcpncpy(dest, buffer, sizeof(buffer)); // Safe: sizeof(buffer) is 256
    free(dest);
    return dest;
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
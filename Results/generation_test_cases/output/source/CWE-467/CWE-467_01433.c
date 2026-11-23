#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *function_bad(char *input) {
    char buffer[100];
    char *ptr = buffer;
    strncpy(ptr, input, sizeof(ptr) - 1);
    ptr[sizeof(ptr) - 1] = '\0';
    return wcpncpy(buffer, input, sizeof(ptr));
}

char *function_good(char *input) {
    char buffer[100];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    return wcpncpy(buffer, input, sizeof(buffer));
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
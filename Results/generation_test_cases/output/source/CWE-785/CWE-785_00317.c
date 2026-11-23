#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(char *input_path) {
    char buffer[100];
    char *result = realpath(input_path, buffer);
    if (result != NULL) {
        printf("Resolved path: %s\n", result);
    }
}

void function_good(char *input_path) {
    char *buffer = malloc(4096);
    if (buffer != NULL) {
        char *result = realpath(input_path, buffer);
        if (result != NULL) {
            printf("Resolved path: %s\n", result);
        }
        free(buffer);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <limits.h>
#include <unistd.h>
#include <string.h>

char *function_bad(char *input_path) {
    char buffer[PATH_MAX/2];
    char *result = realpath(input_path, buffer);
    if (result != NULL) {
        printf("Real path: %s\n", result);
    }
    return result;
}

char *function_good(char *input_path) {
    char *buffer = malloc(PATH_MAX);
    if (buffer == NULL) {
        return NULL;
    }
    char *result = realpath(input_path, buffer);
    if (result != NULL) {
        printf("Real path: %s\n", result);
    }
    free(buffer);
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
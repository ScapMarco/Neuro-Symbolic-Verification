#include <stdio.h>
#include <stdlib.h>
#include <limits.h>
#include <unistd.h>

char *realpath(const char *path, char *resolved_path);

void function_bad(char *input_path) {
    char buffer[PATH_MAX/2];
    char *result = realpath(input_path, buffer);
    if (result != NULL) {
        printf("Resolved path: %s\n", result);
    } else {
        perror("realpath");
    }
}

void function_good(char *input_path) {
    char buffer[PATH_MAX];
    char *result = realpath(input_path, buffer);
    if (result != NULL) {
        printf("Resolved path: %s\n", result);
    } else {
        perror("realpath");
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <path>\n", argv[0]);
        exit(EXIT_FAILURE);
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
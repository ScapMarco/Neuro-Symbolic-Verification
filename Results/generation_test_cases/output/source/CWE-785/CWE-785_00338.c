#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>
#include <limits.h>

void function_bad(char *input_path) {
    char buffer[10];
    char *result;
    
    if (chdir(input_path) == 0) {
        result = getwd(buffer);
        if (result != NULL) {
            printf("Current directory: %s\n", buffer);
        }
    }
}

void function_good(char *input_path) {
    char *buffer;
    char *result;
    
    if (chdir(input_path) == 0) {
        buffer = malloc(PATH_MAX);
        if (buffer != NULL) {
            result = getwd(buffer);
            if (result != NULL) {
                printf("Current directory: %s\n", buffer);
            }
            free(buffer);
        }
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
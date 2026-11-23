#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>
#include <limits.h>

void function_bad(char *input) {
    char buffer[10];
    char *result;
    
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    
    result = getwd(buffer);
    if (result != NULL) {
        printf("Current directory: %s\n", result);
    }
}

void function_good(char *input) {
    char *buffer;
    char *result;
    
    buffer = malloc(PATH_MAX);
    if (buffer == NULL) {
        return;
    }
    
    strncpy(buffer, input, PATH_MAX - 1);
    buffer[PATH_MAX - 1] = '\0';
    
    result = getwd(buffer);
    if (result != NULL) {
        printf("Current directory: %s\n", result);
    }
    
    free(buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
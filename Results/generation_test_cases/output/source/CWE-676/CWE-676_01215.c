#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

char *function_bad(char *input) {
    char buffer[256];
    char *result;
    
    strcpy(buffer, input);
    result = realpath(buffer, NULL);
    
    return result;
}

char *function_good(char *input) {
    char buffer[256];
    char *result;
    
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    result = realpath(buffer, NULL);
    
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    char *bad_result = function_bad(argv[1]);
    if (bad_result) {
        free(bad_result);
    }
    
    char *good_result = function_good(argv[1]);
    if (good_result) {
        free(good_result);
    }
    
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

char *function_bad(char *input) {
    char buffer[1024];
    char *result;
    
    if (input != NULL) {
        strcpy(buffer, input);
    } else {
        strcpy(buffer, "default");
    }
    
    result = getwd(buffer);
    return result;
}

char *function_good(char *input) {
    char buffer[1024];
    char *result;
    
    if (input != NULL) {
        strncpy(buffer, input, sizeof(buffer) - 1);
        buffer[sizeof(buffer) - 1] = '\0';
    } else {
        strncpy(buffer, "default", sizeof(buffer) - 1);
        buffer[sizeof(buffer) - 1] = '\0';
    }
    
    result = getwd(buffer);
    return result;
}

int main(int argc, char *argv[]) {
    char *input = (argc > 1) ? argv[1] : NULL;
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
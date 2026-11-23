#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[128];
    strcpy(buffer, input);
    char *result = getwd(buffer);
    if (result != NULL) {
        printf("Current directory: %s\n", result);
    }
}

void function_good(char *input) {
    char buffer[128];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    char *result = getwd(buffer);
    if (result != NULL) {
        printf("Current directory: %s\n", result);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("test");
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char *buffer = malloc(sizeof(input));
    strcpy(buffer, input);
    free(buffer);
}

void function_good(char *input) {
    char *buffer = malloc(strlen(input) + 1);
    strcpy(buffer, input);
    free(buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
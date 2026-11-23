#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void *alloca(size_t size);

void function_bad(char *input) {
    char *buffer = malloc(100);
    strcpy(buffer, input);
    char *temp = alloca(sizeof(buffer));
    memcpy(temp, buffer, strlen(buffer) + 1);
    free(buffer);
}

void function_good(char *input) {
    char *buffer = malloc(100);
    strcpy(buffer, input);
    char *temp = alloca(100);
    memcpy(temp, buffer, strlen(buffer) + 1);
    free(buffer);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("test");
    return 0;
}
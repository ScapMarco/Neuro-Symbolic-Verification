#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100];
    strcpy(buffer, input);
    memset(buffer, 0, strlen(buffer) + 100);
}

void function_good(char *input) {
    char buffer[100];
    strcpy(buffer, input);
    memset(buffer, 0, strlen(buffer));
}

int main(int argc, char **argv) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
#include <string.h>
#include <stdio.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[16];
    memcpy(buffer, input, strlen(input) + 1);
}

void function_good(char *input) {
    char buffer[16];
    size_t len = strlen(input);
    if (len >= 16) {
        len = 15;
    }
    memcpy(buffer, input, len + 1);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
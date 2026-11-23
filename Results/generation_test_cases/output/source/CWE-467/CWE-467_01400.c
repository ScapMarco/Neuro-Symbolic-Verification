#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[256];
    memcpy(buffer, input, strlen(input));
    char *ptr = buffer;
    char compare[256] = "test";
    memcmp(compare, ptr, sizeof(ptr));
}

void function_good(char *input) {
    char buffer[256];
    memcpy(buffer, input, strlen(input));
    char *ptr = buffer;
    char compare[256] = "test";
    memcmp(compare, ptr, sizeof(buffer));
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
#include <string.h>
#include <stdlib.h>
#include <stdio.h>

char *function_bad(char *input) {
    char buffer[256];
    char *ptr = buffer;
    char *result = stpncpy(ptr, input, sizeof(ptr));
    return result;
}

char *function_good(char *input) {
    char buffer[256];
    char *result = stpncpy(buffer, input, sizeof(buffer));
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
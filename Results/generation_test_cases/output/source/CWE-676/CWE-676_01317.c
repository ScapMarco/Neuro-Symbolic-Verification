#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    memcpy(buffer, input, strlen(input));
    buffer[strlen(input)] = '\0';
    return memcmp(buffer, "test", 4);
}

int function_good(char *input) {
    char buffer[100];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    return memcmp(buffer, "test", 4);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("test");
    return 0;
}
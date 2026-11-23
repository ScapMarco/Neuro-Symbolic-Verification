#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[64];
    char *large_buffer = (char*)malloc(128);
    if (large_buffer) {
        strcpy(large_buffer, input);
        __memmove_chk(buffer, large_buffer, strlen(input) + 1, 64);
        free(large_buffer);
    }
}

void function_good(char *input) {
    char buffer[64];
    char *large_buffer = (char*)malloc(128);
    if (large_buffer) {
        strcpy(large_buffer, input);
        size_t len = strlen(input);
        if (len < 64) {
            __memmove_chk(buffer, large_buffer, len + 1, 64);
        }
        free(large_buffer);
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("safe");
    return 0;
}
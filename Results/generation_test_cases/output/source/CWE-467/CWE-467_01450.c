#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[100];
    char *ptr = buffer;
    strncpy(ptr, input, sizeof(ptr) - 1);
    ptr[sizeof(ptr) - 1] = '\0';
    memcpy(buffer, ptr, sizeof(ptr));
}

void function_good(char *input) {
    char buffer[100];
    char *ptr = buffer;
    strncpy(ptr, input, sizeof(buffer) - 1);
    ptr[sizeof(buffer) - 1] = '\0';
    memcpy(buffer, ptr, sizeof(buffer));
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
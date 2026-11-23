#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *ptr = buffer;
    strncmp(ptr, "test", sizeof(ptr));
}

void function_good(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *ptr = buffer;
    strncmp(ptr, "test", sizeof(buffer));
}

int main(int argc, char **argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default");
    }
    function_good("test_input");
    return 0;
}
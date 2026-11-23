#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sink_function(char *buffer) {
    char *ptr = alloca(100);
    strcpy(ptr, buffer);
    printf("%s\n", ptr);
}

void function_bad(char *input) {
    sink_function(input);
}

void function_good(char *input) {
    char *ptr = alloca(100);
    strncpy(ptr, input, 99);
    ptr[99] = '\0';
    printf("%s\n", ptr);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("test");
    return 0;
}
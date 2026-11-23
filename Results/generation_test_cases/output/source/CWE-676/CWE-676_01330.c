#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sink_function_bad(char* buffer) {
    char* alloc_ptr = alloca(100);
    strcpy(alloc_ptr, buffer);
    printf("Buffer content: %s\n", alloc_ptr);
}

void sink_function_good(char* buffer) {
    char* alloc_ptr = alloca(strlen(buffer) + 1);
    strcpy(alloc_ptr, buffer);
    printf("Buffer content: %s\n", alloc_ptr);
}

void function_bad(char* input) {
    sink_function_bad(input);
}

void function_good(char* input) {
    sink_function_good(input);
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("safe");
    return 0;
}
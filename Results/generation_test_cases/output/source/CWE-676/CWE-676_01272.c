#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char* input) {
    char* buffer;
    int size = atoi(input);
    buffer = (char*) alloca(size);
    strcpy(buffer, "test");
}

void function_good(char* input) {
    char* buffer;
    int size = atoi(input);
    if (size > 0 && size < 1024) {
        buffer = (char*) alloca(size);
        strcpy(buffer, "test");
    }
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    }
    function_good("100");
    return 0;
}
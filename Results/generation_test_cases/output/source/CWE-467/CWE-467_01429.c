#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char* input) {
    char buffer[256];
    memcpy(buffer, input, strlen(input));
    char* ptr = buffer;
    char* target = "test";
    memcmp(ptr, target, sizeof(ptr));
}

void function_good(char* input) {
    char buffer[256];
    memcpy(buffer, input, strlen(input));
    char* ptr = buffer;
    char* target = "test";
    memcmp(ptr, target, sizeof(buffer));
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default");
    }
    function_good("test");
    return 0;
}
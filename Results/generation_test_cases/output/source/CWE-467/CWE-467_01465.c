#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char* input) {
    char buffer[256];
    memcpy(buffer, input, strlen(input));
    char* ptr = buffer;
    char other[256] = "teststring";
    memcmp(ptr, other, sizeof(ptr));
}

void function_good(char* input) {
    char buffer[256];
    memcpy(buffer, input, strlen(input));
    char other[256] = "teststring";
    memcmp(buffer, other, sizeof(buffer));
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
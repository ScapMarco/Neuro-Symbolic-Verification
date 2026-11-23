#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100] = "Initial";
    char *ptr = input;
    strncat(buffer, ptr, sizeof(ptr));
}

void function_good(char *input) {
    char buffer[100] = "Initial";
    char *ptr = input;
    strncat(buffer, ptr, sizeof(buffer) - strlen(buffer) - 1);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good(argv[1]);
    } else {
        char test[] = "Test";
        function_bad(test);
        function_good(test);
    }
    return 0;
}
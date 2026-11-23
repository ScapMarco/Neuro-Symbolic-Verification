#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[10];
    strncpy(buffer, input, 15);
    printf("Buffer: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[10];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    printf("Buffer: %s\n", buffer);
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
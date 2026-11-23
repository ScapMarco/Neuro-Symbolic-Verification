#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[100];
    stpncpy(buffer, input, 100);
    printf("Copied string: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[100];
    size_t input_len = strlen(input);
    if (input_len < 100) {
        stpncpy(buffer, input, input_len + 1);
    } else {
        stpncpy(buffer, input, 99);
        buffer[99] = '\0';
    }
    printf("Copied string: %s\n", buffer);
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
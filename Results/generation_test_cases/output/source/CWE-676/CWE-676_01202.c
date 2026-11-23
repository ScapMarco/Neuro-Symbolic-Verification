#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100] = "Hello";
    strncat(buffer, input, 200); 
}

void function_good(char *input) {
    char buffer[100] = "Hello";
    size_t input_len = strlen(input);
    if (input_len < 95) {
        strncat(buffer, input, input_len);
    } else {
        strncat(buffer, input, 94);
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("safe_input");
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100] = "Hello";
    __strncat_chk(buffer, input, 50, 100);
    printf("%s\n", buffer);
}

void function_good(char *input) {
    char buffer[100] = "Hello";
    size_t input_len = strlen(input);
    if (input_len < 50) {
        __strncat_chk(buffer, input, input_len, 100);
    } else {
        __strncat_chk(buffer, input, 49, 100);
    }
    printf("%s\n", buffer);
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
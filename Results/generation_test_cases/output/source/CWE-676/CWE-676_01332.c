#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100];
    wcpncpy(buffer, input, 50);
    printf("Copied string: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[100];
    size_t len = strlen(input);
    if (len < 50) {
        wcpncpy(buffer, input, len + 1);
    } else {
        wcpncpy(buffer, input, 50);
        buffer[50] = '\0';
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
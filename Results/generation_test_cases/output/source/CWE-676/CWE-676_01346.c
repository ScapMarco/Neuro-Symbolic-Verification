#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100];
    memmove(buffer, input, strlen(input) + 1);
    printf("Copied: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[100];
    size_t len = strlen(input);
    if (len < sizeof(buffer)) {
        memmove(buffer, input, len + 1);
        printf("Copied: %s\n", buffer);
    } else {
        fprintf(stderr, "Input too long\n");
    }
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
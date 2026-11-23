#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100];
    strcpy(buffer, input);
    int len = strlen(buffer);
    printf("Length: %d\n", len);
}

void function_good(char *input) {
    char buffer[100];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    int len = strlen(buffer);
    printf("Length: %d\n", len);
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
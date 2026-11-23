#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    memcpy(buffer, input, strlen(input));
    buffer[strlen(input)] = '\0';
    return memcmp(buffer, "test", 4);
}

int function_good(char *input) {
    char buffer[100];
    if (strlen(input) < sizeof(buffer)) {
        memcpy(buffer, input, strlen(input) + 1);
        return memcmp(buffer, "test", 4);
    }
    return -1;
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    }
    function_good("test");
    return 0;
}
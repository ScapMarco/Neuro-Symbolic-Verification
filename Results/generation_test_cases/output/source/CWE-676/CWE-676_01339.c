#include <stdio.h>
#include <string.h>
#include <stdlib.h>

char *function_bad(char *input) {
    char buffer[100];
    char *result = stpcpy(buffer, input);
    return result;
}

char *function_good(char *input) {
    char buffer[100];
    if (strlen(input) < sizeof(buffer)) {
        char *result = stpcpy(buffer, input);
        return result;
    }
    return NULL;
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
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *ptr = buffer;
    if (memcmp(ptr, "test", sizeof(ptr)) == 0) {
        printf("Match\n");
    }
}

void function_good(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *ptr = buffer;
    if (memcmp(ptr, "test", sizeof(buffer)) == 0) {
        printf("Match\n");
    }
}

int main(int argc, char **argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default");
    }
    function_good("test");
    return 0;
}
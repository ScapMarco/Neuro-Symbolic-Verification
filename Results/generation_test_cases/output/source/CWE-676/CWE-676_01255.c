#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sink_memcpy(void *dest, const void *src, size_t n) {
    memcpy(dest, src, n);
}

void function_bad(char *input) {
    char buffer[100];
    int len = strlen(input);
    if (len > 100) {
        len = 100;
    }
    sink_memcpy(buffer, input, len);
    printf("Copied: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[100];
    size_t len = strlen(input);
    if (len >= 100) {
        len = 99;
    }
    memcpy(buffer, input, len);
    buffer[len] = '\0';
    printf("Copied: %s\n", buffer);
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
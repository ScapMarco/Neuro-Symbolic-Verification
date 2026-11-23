#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sink_memcpy(void *dest, const void *src, size_t n) {
    memcpy(dest, src, n);
}

void function_bad(char *input) {
    char buffer[100];
    char *ptr = malloc(200);
    if (ptr == NULL) return;
    
    memcpy(ptr, input, strlen(input) + 1);
    sink_memcpy(buffer, ptr, strlen(input) + 1);
    free(ptr);
}

void function_good(char *input) {
    char buffer[100];
    char *ptr = malloc(200);
    if (ptr == NULL) return;
    
    size_t len = strlen(input);
    if (len >= 200) len = 199;
    memcpy(ptr, input, len + 1);
    if (len >= 100) len = 99;
    sink_memcpy(buffer, ptr, len + 1);
    free(ptr);
}

int main(int argc, char **argv) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good(argv[1]);
    } else {
        char test[] = "test";
        function_bad(test);
        function_good(test);
    }
    return 0;
}
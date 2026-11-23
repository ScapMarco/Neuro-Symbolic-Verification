#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void my_memmove(void *dest, const void *src, size_t n) {
    memmove(dest, src, n);
}

void function_bad(char *input) {
    char *buffer = malloc(100);
    if (buffer == NULL) return;
    strcpy(buffer, "test data");
    my_memmove(buffer, input, sizeof(input));
    free(buffer);
}

void function_good(char *input) {
    char *buffer = malloc(100);
    if (buffer == NULL) return;
    strcpy(buffer, "test data");
    memmove(buffer, input, strlen(input) + 1);
    free(buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
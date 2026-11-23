#include <stdio.h>
#include <stdlib.h>
#include <limits.h>
#include <unistd.h>

char *function_bad(char *input) {
    char buffer[PATH_MAX];
    char *result = realpath(input, buffer);
    return result;
}

char *function_good(char *input) {
    char buffer[PATH_MAX];
    char *result = realpath(input, buffer);
    if (result == NULL) {
        return NULL;
    }
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    char *bad_result = function_bad(argv[1]);
    char *good_result = function_good(argv[1]);
    if (bad_result) {
        printf("Bad result: %s\n", bad_result);
    }
    if (good_result) {
        printf("Good result: %s\n", good_result);
    }
    return 0;
}
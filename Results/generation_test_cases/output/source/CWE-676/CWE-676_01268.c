#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    sscanf(input, "%s", buffer);
    return strlen(buffer);
}

int function_good(char *input) {
    char buffer[100];
    int result;
    sscanf(input, "%99s", buffer);
    return strlen(buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
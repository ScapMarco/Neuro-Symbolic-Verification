#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    FILE *file = fopen(input, "r");
    if (file == NULL) {
        return -1;
    }
    fscanf(file, "%s", buffer);
    fclose(file);
    return 0;
}

int function_good(char *input) {
    char buffer[100];
    FILE *file = fopen(input, "r");
    if (file == NULL) {
        return -1;
    }
    fscanf(file, "%99s", buffer);
    fclose(file);
    return 0;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return -1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
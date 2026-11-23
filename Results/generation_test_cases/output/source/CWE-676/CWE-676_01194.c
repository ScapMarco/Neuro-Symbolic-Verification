#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    char *format = "%s %s %s";
    int result = vsscanf(input, format, buffer);
    return result;
}

int function_good(char *input) {
    char buffer[100];
    char *format = "%s %s %s";
    int result = vsscanf(input, format, buffer);
    return result;
}

int main(int argc, char **argv) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("test test test");
    return 0;
}
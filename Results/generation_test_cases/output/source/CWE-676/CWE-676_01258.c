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

int main(int argc, char *argv[]) {
    char *input = argv[1];
    function_bad(input);
    function_good("test input");
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <stdarg.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    result = vsnprintf(buffer, 100, input, NULL);
    return result;
}

int function_good(char *input, ...) {
    char buffer[100];
    int result;
    va_list args;
    va_start(args, input);
    result = vsnprintf(buffer, 100, input, args);
    va_end(args);
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good("safe input");
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>

int function_bad(char *input) {
    char buffer[100];
    int result = vsprintf(buffer, input, NULL);
    return result;
}

int function_good(char *input, ...) {
    char buffer[100];
    va_list args;
    va_start(args, input);
    int result = vsprintf(buffer, input, args);
    va_end(args);
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("test");
    
    return 0;
}
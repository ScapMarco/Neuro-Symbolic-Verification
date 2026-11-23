#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdarg.h>

static void sink_function_bad(char *buffer, size_t size, const char *format, ...) {
    va_list args;
    va_start(args, format);
    __vsnprintf_chk(buffer, size, 0, size, format, args);
    va_end(args);
}

static void sink_function_good(char *buffer, size_t size, const char *format, ...) {
    va_list args;
    va_start(args, format);
    __vsnprintf_chk(buffer, size, 0, size, format, args);
    va_end(args);
}

void function_bad(char *input) {
    char buffer[100];
    sink_function_bad(buffer, sizeof(buffer), "%s", input);
    printf("Result: %s\n", buffer);
}

void function_good(char *input) {
    char buffer[100];
    snprintf(buffer, sizeof(buffer), "%s", input);
    printf("Result: %s\n", buffer);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("safe input");
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

static int __snprintf_chk (char *str, size_t strsz, int flag, size_t osz, const char *format, ...) __attribute__((__nothrow__, __format__ (__printf__, 5, 6)));

static void function_bad(char *input) {
    char buffer[100];
    int result = __snprintf_chk(buffer, sizeof(buffer), 0, sizeof(buffer), "%s", input);
    printf("Result: %d\n", result);
}

static void function_good(char *input) {
    char buffer[100];
    int result = __snprintf_chk(buffer, sizeof(buffer), 0, sizeof(buffer), "%s", input);
    printf("Result: %d\n", result);
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("safe_input");
    return 0;
}
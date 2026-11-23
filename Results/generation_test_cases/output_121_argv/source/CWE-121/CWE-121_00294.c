#include <string.h>
#include <stdlib.h>
#include <stdio.h>

void function_bad(char *input) {
    char buffer[16];
    size_t len = strlen(input);
    memcpy(buffer, input, len); // Vulnerable: no bounds checking
}

void function_good(char *input) {
    char buffer[16];
    size_t len = strlen(input);
    size_t copy_len = (len < 15) ? len : 15;
    memcpy(buffer, input, copy_len); // Safe: bounds checked
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good(argv[1]);
    }
    return 0;
}
#include <string.h>
#include <stdlib.h>
#include <stdio.h>

void function_bad(char *input) {
    char buffer[16];
    size_t input_len = strlen(input);
    memcpy(buffer, input, input_len); // Vulnerable: no bounds checking
}

void function_good(char *input) {
    char buffer[16];
    size_t input_len = strlen(input);
    size_t copy_len = (input_len < 15) ? input_len : 15; // Safe: bounded copy
    memcpy(buffer, input, copy_len);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
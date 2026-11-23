#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[16];
    strncpy(buffer, input, 20); 
    buffer[15] = '\0';
}

void function_good(char *input) {
    char buffer[16];
    size_t len = strlen(input);
    if (len >= 16) {
        len = 15;
    }
    strncpy(buffer, input, len);
    buffer[len] = '\0';
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
        function_good(argv[1]);
    }
    return 0;
}
#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *ptr = buffer;
    memcmp(ptr, "test", sizeof(ptr));  // Vulnerable: sizeof(ptr) returns 8 on 64-bit
}

void function_good(char *input) {
    char buffer[256];
    strcpy(buffer, input);
    char *ptr = buffer;
    memcmp(ptr, "test", sizeof(buffer));  // Safe: sizeof(buffer) returns 256
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default");
    }
    function_good("test");
    return 0;
}
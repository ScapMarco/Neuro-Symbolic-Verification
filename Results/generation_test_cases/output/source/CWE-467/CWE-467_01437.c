#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void function_bad(char* input) {
    char buffer[256];
    strcpy(buffer, input);
    char* ptr = buffer;
    char compare[256] = "test";
    memcmp(ptr, compare, sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
}

void function_good(char* input) {
    char buffer[256];
    strcpy(buffer, input);
    char compare[256] = "test";
    memcmp(buffer, compare, sizeof(buffer)); // Safe: sizeof(buffer) is 256
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default");
    }
    function_good("test_input");
    return 0;
}
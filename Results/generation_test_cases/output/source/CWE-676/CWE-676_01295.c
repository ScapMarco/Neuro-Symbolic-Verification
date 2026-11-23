#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char* input) {
    char buffer[100];
    memset(buffer, 0, 150); 
    strcpy(buffer, input);
}

void function_good(char* input) {
    char buffer[100];
    memset(buffer, 0, sizeof(buffer));
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
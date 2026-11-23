#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int seteuid(uid_t uid) {
    return 0;
}

void function_bad(int input) {
    seteuid(0);
    if (input > 1000) {
        char buffer[1024];
        memset(buffer, 0, sizeof(buffer));
        sprintf(buffer, "Processing input: %d", input);
        printf("%s\n", buffer);
    }
}

void function_good(int input) {
    if (input > 1000) {
        char buffer[1024];
        memset(buffer, 0, sizeof(buffer));
        sprintf(buffer, "Processing input: %d", input);
        printf("%s\n", buffer);
    }
}

int main(int argc, char *argv[]) {
    int input = 0;
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    function_bad(input);
    function_good(input);
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    strcpy(buffer, input);
    setuid(0);
    printf("Running with uid: %d\n", getuid());
    return 0;
}

int function_good(char *input) {
    char buffer[100];
    strcpy(buffer, input);
    setuid(1000);
    printf("Running with uid: %d\n", getuid());
    return 0;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("safe_input");
    return 0;
}
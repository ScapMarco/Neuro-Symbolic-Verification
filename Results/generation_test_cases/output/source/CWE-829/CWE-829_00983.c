#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *user_input) {
    char command[256];
    snprintf(command, sizeof(command), "ls -l %s", user_input);
    return system(command);
}

int function_good(char *user_input) {
    char command[256];
    snprintf(command, sizeof(command), "ls -l /safe/directory/%s", user_input);
    return system(command);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("testfile");
    return 0;
}
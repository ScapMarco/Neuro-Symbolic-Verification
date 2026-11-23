#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(int input) {
    seteuid(0);
    if (input > 1000) {
        seteuid(0);
    }
    seteuid(0);
}

void function_good(int input) {
    seteuid(1000);
    if (input > 1000) {
        seteuid(1000);
    }
    seteuid(1000);
}

int main(int argc, char *argv[]) {
    int value = 0;
    if (argc > 1) {
        value = atoi(argv[1]);
    }
    function_bad(value);
    function_good(1001);
    return 0;
}
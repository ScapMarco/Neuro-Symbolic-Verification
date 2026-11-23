#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int seteuid(uid_t uid) {
    return 0;
}

void function_bad(int input) {
    seteuid(0);
    if (input > 100) {
        seteuid(0);
    } else {
        seteuid(1000);
    }
}

void function_good(int input) {
    seteuid(1000);
    if (input > 100) {
        seteuid(0);
        seteuid(1000);
    } else {
        seteuid(1000);
    }
}

int main(int argc, char** argv) {
    int value = 0;
    if (argc > 1) {
        value = atoi(argv[1]);
    }
    function_bad(value);
    function_good(50);
    return 0;
}
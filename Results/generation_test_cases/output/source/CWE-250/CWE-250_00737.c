#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    seteuid(0);
    if (input > 100) {
        seteuid(0);
    } else {
        seteuid(1000);
    }
    seteuid(0);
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
    if (argc != 2) {
        return 1;
    }
    int input = atoi(argv[1]);
    function_bad(input);
    function_good(input);
    return 0;
}
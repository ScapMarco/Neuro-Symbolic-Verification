#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(int arg) {
    if (arg == 1) {
        setuid(0);
        printf("Privileged operation performed\n");
    }
}

void function_good(int arg) {
    if (arg == 1) {
        setuid(1000);
        printf("Safe operation performed\n");
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    
    int input = atoi(argv[1]);
    function_bad(input);
    function_good(input);
    
    return 0;
}
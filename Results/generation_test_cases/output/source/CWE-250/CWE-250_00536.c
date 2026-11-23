#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    if (geteuid() == 0) {
        setegid(input);
        printf("Privilege escalated to gid %d\n", input);
    }
    return;
}

void function_good(int input) {
    if (geteuid() == 0) {
        setegid(input);
        setegid(1000);
        printf("Privilege escalated to gid %d and dropped\n", input);
    }
    return;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    int input = atoi(argv[1]);
    function_bad(input);
    function_good(input);
    return 0;
}
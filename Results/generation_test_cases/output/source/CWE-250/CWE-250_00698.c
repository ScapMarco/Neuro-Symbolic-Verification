#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    gid_t current_gid = getegid();
    if (input > 1000) {
        setegid(0);
        printf("Privilege escalated to root\n");
    }
    setegid(current_gid);
}

void function_good(int input) {
    gid_t current_gid = getegid();
    if (input > 1000) {
        setegid(0);
        printf("Privilege escalated to root\n");
    }
    setegid(current_gid);
}

int main(int argc, char *argv[]) {
    int input = 0;
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    function_bad(input);
    function_good(1001);
    return 0;
}
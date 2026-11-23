#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setegid_wrapper(gid_t gid) {
    setegid(gid);
}

void function_bad(int input) {
    gid_t current_gid = getegid();
    if (input > 1000) {
        setegid_wrapper(0);
        printf("Privilege escalated to root\n");
    }
    setegid_wrapper(current_gid);
    printf("Privilege dropped back to original gid\n");
}

void function_good(int input) {
    gid_t current_gid = getegid();
    if (input > 1000) {
        setegid_wrapper(0);
        printf("Privilege escalated to root\n");
        setegid_wrapper(current_gid);
        printf("Privilege dropped back to original gid\n");
    } else {
        printf("No privilege escalation needed\n");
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
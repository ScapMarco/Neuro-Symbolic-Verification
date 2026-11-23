#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setgid_wrapper(gid_t gid) {
    setgid(gid);
}

void function_bad(int input) {
    setgid_wrapper(input);
    printf("Privileged operation performed with gid: %d\n", input);
}

void function_good(int input) {
    if (setgid(input) != 0) {
        printf("Failed to set gid: %d\n", input);
    } else {
        printf("Successfully set gid: %d\n", input);
    }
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
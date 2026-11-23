#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setgid_wrapper(gid_t gid) {
    setgid(gid);
}

void function_bad(int input) {
    gid_t gid = (gid_t)input;
    setgid_wrapper(gid);
    printf("Privileged operation performed with gid: %d\n", gid);
}

void function_good(int input) {
    gid_t gid = (gid_t)input;
    if (setgid(gid) != 0) {
        printf("Failed to set gid: %d\n", gid);
    } else {
        printf("Successfully set gid: %d\n", gid);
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
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setgid_wrapper(gid_t gid) {
    if (setgid(gid) != 0) {
        perror("setgid failed");
    }
}

void function_bad(int input_gid) {
    gid_t current_gid = getgid();
    setgid(input_gid);
    printf("Privileged operation performed, but privileges not dropped\n");
    setgid(current_gid);
}

void function_good(int input_gid) {
    gid_t current_gid = getgid();
    setgid(input_gid);
    printf("Privileged operation performed\n");
    setgid(current_gid);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <gid>\n", argv[0]);
        exit(1);
    }
    
    int input_gid = atoi(argv[1]);
    function_bad(input_gid);
    function_good(input_gid);
    
    return 0;
}
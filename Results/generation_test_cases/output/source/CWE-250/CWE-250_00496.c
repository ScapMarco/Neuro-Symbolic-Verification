#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int gid) {
    setgid(gid);
    printf("Privileged operation performed\n");
    // Privileges not dropped
}

void function_good(int gid) {
    setgid(gid);
    if (setgid(getgid()) != 0) {
        printf("Failed to drop privileges\n");
    }
    printf("Privileged operation performed and privileges dropped\n");
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    int gid = atoi(argv[1]);
    function_bad(gid);
    function_good(gid);
    return 0;
}
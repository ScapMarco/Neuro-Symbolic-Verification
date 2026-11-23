#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int gid) {
    if (setgid(gid) != 0) {
        exit(1);
    }
    // Privileged operation performed but privileges not dropped
    char *buffer = malloc(1024);
    if (buffer != NULL) {
        sprintf(buffer, "Processing user data with gid %d\n", gid);
        printf("%s", buffer);
        free(buffer);
    }
    // Privileges still active after operation
}

void function_good(int gid) {
    if (setgid(gid) != 0) {
        exit(1);
    }
    // Perform necessary privileged operation
    char *buffer = malloc(1024);
    if (buffer != NULL) {
        sprintf(buffer, "Processing user data with gid %d\n", gid);
        printf("%s", buffer);
        free(buffer);
    }
    // Drop privileges after operation
    if (setgid(getgid()) != 0) {
        exit(1);
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    int gid = atoi(argv[1]);
    function_bad(gid);
    function_good(gid);
    return 0;
}
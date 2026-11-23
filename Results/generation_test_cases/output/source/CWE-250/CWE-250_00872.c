#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int gid) {
    setgid(gid);
    // Privileged operation performed, but privileges not dropped
    // This is a vulnerability: the program continues with elevated privileges
    char *buffer = malloc(1024);
    if (buffer) {
        sprintf(buffer, "Processing with gid %d\n", gid);
        printf("%s", buffer);
        free(buffer);
    }
}

void function_good(int gid) {
    // Perform privileged operation
    setgid(gid);
    // Drop privileges after use
    if (setgid(getgid()) != 0) {
        // Handle error appropriately
    }
    // Now operating with normal privileges
    char *buffer = malloc(1024);
    if (buffer) {
        sprintf(buffer, "Processing with gid %d\n", gid);
        printf("%s", buffer);
        free(buffer);
    }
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
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(int gid) {
    setegid(gid);
    // Privileged operation performed but privileges not dropped
    char *buffer = malloc(100);
    if (buffer) {
        strcpy(buffer, "test");
        free(buffer);
    }
    // Privileges still active after operation
}

void function_good(int gid) {
    setegid(gid);
    // Privileged operation performed
    char *buffer = malloc(100);
    if (buffer) {
        strcpy(buffer, "test");
        free(buffer);
    }
    // Drop privileges after operation
    setegid(1000); // Drop to regular user gid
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
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void mock_setegid(gid_t gid) {
    // Mock implementation of setegid
    if (gid == 0) {
        printf("Privileged operation: setegid(0) called\n");
    } else {
        printf("Non-privileged operation: setegid(%d) called\n", gid);
    }
}

void function_bad(int input) {
    // Vulnerable code: performs privileged operation and doesn't drop privileges
    if (input > 1000) {
        mock_setegid(0);  // Privileged operation
        printf("Performing privileged task\n");
        // Privileges not dropped after operation
    } else {
        mock_setegid(1000);  // Normal operation
        printf("Performing normal task\n");
    }
}

void function_good(int input) {
    // Safe code: performs privileged operation only when necessary and drops privileges
    if (input > 1000) {
        mock_setegid(0);  // Privileged operation
        printf("Performing privileged task\n");
        mock_setegid(1000);  // Drop privileges after operation
    } else {
        mock_setegid(1000);  // Normal operation
        printf("Performing normal task\n");
    }
}

int main(int argc, char *argv[]) {
    int input = 0;
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    function_bad(input);
    function_good(input);
    return 0;
}
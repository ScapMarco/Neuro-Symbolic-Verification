#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int seteuid(uid_t uid) {
    // Mock implementation for testing
    if (uid == 0) {
        printf("Privilege escalation to root\n");
    } else {
        printf("Setting effective user ID to %d\n", uid);
    }
    return 0;
}

void function_bad(int input) {
    if (input == 1) {
        seteuid(0);
        printf("Performing privileged operation\n");
        // Privileges not dropped after use
    } else {
        seteuid(1000);
        printf("Performing normal operation\n");
    }
}

void function_good(int input) {
    if (input == 1) {
        seteuid(0);
        printf("Performing privileged operation\n");
        seteuid(1000); // Drop privileges after use
    } else {
        seteuid(1000);
        printf("Performing normal operation\n");
    }
}

int main(int argc, char *argv[]) {
    int input = 1;
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    function_bad(input);
    function_good(input);
    return 0;
}
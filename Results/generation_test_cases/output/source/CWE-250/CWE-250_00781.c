#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int seteuid(uid_t uid) {
    // Mock implementation for testing
    if (uid == 0) {
        printf("Setting effective UID to root\n");
    } else {
        printf("Setting effective UID to %d\n", uid);
    }
    return 0;
}

void function_bad(int input) {
    // Vulnerable code: set elevated privileges but don't drop them
    if (input == 1) {
        seteuid(0);  // Gain root privileges
        printf("Performing privileged operation\n");
        // Privileges not dropped after use
    } else {
        seteuid(1000);  // Normal user privileges
        printf("Performing normal operation\n");
    }
}

void function_good(int input) {
    // Safe code: set privileges only when necessary and drop them
    if (input == 1) {
        seteuid(0);  // Gain root privileges
        printf("Performing privileged operation\n");
        seteuid(1000);  // Drop privileges back to normal user
    } else {
        seteuid(1000);  // Normal user privileges
        printf("Performing normal operation\n");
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
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void mock_setuid(uid_t uid) {
    // Mock implementation of setuid for testing
    if (uid == 0) {
        printf("Privilege escalated to root\n");
    } else {
        printf("Privilege dropped to uid %d\n", uid);
    }
}

void function_bad(int input) {
    if (input == 1) {
        mock_setuid(0);
        printf("Performing privileged operation\n");
        // Privilege escalation without dropping privileges
        mock_setuid(1000); // This should be done after operations
    }
}

void function_good(int input) {
    if (input == 1) {
        mock_setuid(0);
        printf("Performing privileged operation\n");
        mock_setuid(1000); // Drop privileges after operation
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
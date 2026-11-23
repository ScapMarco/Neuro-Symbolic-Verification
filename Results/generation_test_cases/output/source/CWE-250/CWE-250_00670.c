#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setresuid(uid_t uid, gid_t gid, uid_t suid) {
    // Mock implementation for testing
    if (uid != 0) {
        printf("setresuid called with uid: %d\n", uid);
    }
}

void function_bad(char *input) {
    uid_t current_uid = getuid();
    if (current_uid == 0) {
        setresuid(1000, 1000, 1000);
        printf("Privileged operation performed\n");
        setresuid(0, 0, 0);
        printf("Privileges escalated\n");
        // Vulnerability: privileged operation performed but privileges not dropped
        // The program performs privileged operations but fails to drop elevated privileges
        // This is a simplified version of the vulnerability - in real scenario
        // the program might perform operations that require root privileges
        // but then continue running with those privileges
        if (input != NULL) {
            printf("Processing input: %s\n", input);
        }
    }
}

void function_good(char *input) {
    uid_t current_uid = getuid();
    if (current_uid == 0) {
        setresuid(1000, 1000, 1000);
        printf("Privileged operation performed\n");
        // Correctly drop privileges after operation
        setresuid(1000, 1000, 1000);
        if (input != NULL) {
            printf("Processing input: %s\n", input);
        }
    }
}

int main(int argc, char *argv[]) {
    char *input = (argc > 1) ? argv[1] : "test_input";
    function_bad(input);
    function_good(input);
    return 0;
}
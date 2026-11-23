#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void mock_setgid(gid_t gid) {
    // Mock implementation for testing
    if (gid == 0) {
        printf("Privilege escalation to root\n");
    } else {
        printf("Setting group ID to %d\n", gid);
    }
}

void function_bad(int input_gid) {
    // Vulnerable code: performs privileged operation without dropping privileges
    mock_setgid(input_gid);
    // Privileges not dropped after use
    printf("Privileged operation completed, privileges still active\n");
}

void function_good(int input_gid) {
    // Safe code: performs operation with minimal required privileges
    if (input_gid > 0) {
        mock_setgid(input_gid);
        printf("Group ID set safely\n");
    } else {
        printf("Invalid group ID, no operation performed\n");
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <gid>\n", argv[0]);
        return 1;
    }
    
    int gid = atoi(argv[1]);
    
    function_bad(gid);
    function_good(gid);
    
    return 0;
}
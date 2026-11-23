#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int setgid_mock(gid_t gid) {
    // Mock implementation of setgid that matches the system signature
    if (gid == 0) {
        printf("Privilege escalated to root\n");
    } else {
        printf("Changed group ID to %d\n", gid);
    }
    return 0; // Mock return value
}

void function_bad(int input_gid) {
    // Vulnerable code: sets group ID but doesn't drop privileges afterward
    setgid_mock(input_gid);
    // Privileged operation performed, but privileges not dropped
    printf("Performing privileged task with elevated privileges\n");
    // Simulate some privileged work
    if (input_gid == 0) {
        printf("Root privileges used for task\n");
    }
}

void function_good(int input_gid) {
    // Safe code: sets group ID and then drops to lower privilege
    setgid_mock(input_gid);
    // Drop privileges after use
    if (input_gid == 0) {
        setgid_mock(1000); // Drop to regular user group
        printf("Privileges dropped to user group\n");
    }
    printf("Performing task with appropriate privileges\n");
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("Usage: %s <gid>\n", argv[0]);
        return 1;
    }
    
    int gid = atoi(argv[1]);
    
    function_bad(gid);
    function_good(gid);
    
    return 0;
}
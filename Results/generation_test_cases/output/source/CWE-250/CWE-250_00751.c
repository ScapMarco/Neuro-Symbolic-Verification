#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int setgid(gid_t gid) {
    // Mock implementation of setgid
    if (gid == 0) {
        printf("Privilege escalation to root\n");
    } else {
        printf("Changed group ID to %d\n", gid);
    }
    return 0;
}

void function_bad(int input_gid) {
    // Vulnerable code: sets group ID but doesn't drop privileges
    setgid(input_gid);
    // Privileged operation performed but privileges not dropped
    printf("Continuing with elevated privileges\n");
}

void function_good(int input_gid) {
    // Safe code: sets group ID and then drops privileges
    setgid(input_gid);
    // Drop privileges by setting to a non-root group
    setgid(1000);  // Example: change to regular user group
    printf("Privileges successfully dropped\n");
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <gid_value>\n", argv[0]);
        return 1;
    }
    
    int gid_value = atoi(argv[1]);
    
    function_bad(gid_value);
    function_good(gid_value);
    
    return 0;
}
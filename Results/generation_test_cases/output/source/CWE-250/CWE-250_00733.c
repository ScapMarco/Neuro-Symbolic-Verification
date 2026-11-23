#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setgid_mock(gid_t gid) {
    // Mock implementation of setgid
    if (gid == 0) {
        printf("Privilege escalated to root\n");
    } else {
        printf("Changed group ID to %d\n", gid);
    }
}

void function_bad(int input_gid) {
    setgid_mock(0);
    setgid_mock(input_gid);
    printf("Performing privileged operation\n");
    // Privileges not dropped after use
}

void function_good(int input_gid) {
    setgid_mock(input_gid);
    printf("Performing necessary operation\n");
    // Privileges properly maintained for required task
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
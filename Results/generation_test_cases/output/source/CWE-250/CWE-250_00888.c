#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setgid_mock(gid_t gid) {
    // Mock implementation for testing
    if (gid == 0) {
        printf("Privilege escalation to root\n");
    } else {
        printf("Changed group ID to %d\n", gid);
    }
}

void function_bad(int input_gid) {
    setgid_mock(0);
    setgid_mock(input_gid);
}

void function_good(int input_gid) {
    setgid_mock(input_gid);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    int input_gid = atoi(argv[1]);
    
    function_bad(input_gid);
    function_good(input_gid);
    
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void mock_setegid(gid_t gid) {
    // Mock implementation for testing
    if (gid == 0) {
        printf("Privileged operation performed: setegid(0)\n");
    } else {
        printf("setegid(%d) called\n", gid);
    }
}

void function_bad(int input) {
    // Privileged operation performed
    mock_setegid(0);
    
    // Unnecessary privilege usage - using root privileges for non-privileged task
    if (input > 100) {
        printf("Processing high input value\n");
    } else {
        printf("Processing low input value\n");
    }
    
    // Privileges not dropped after use
}

void function_good(int input) {
    // Use appropriate privilege level
    mock_setegid(1000); // Standard user group
    
    if (input > 100) {
        printf("Processing high input value\n");
    } else {
        printf("Processing low input value\n");
    }
    
    // Privileges properly maintained at appropriate level
}

int main(int argc, char *argv[]) {
    int input_value = 0;
    
    if (argc > 1) {
        input_value = atoi(argv[1]);
    }
    
    function_bad(input_value);
    function_good(input_value);
    
    return 0;
}
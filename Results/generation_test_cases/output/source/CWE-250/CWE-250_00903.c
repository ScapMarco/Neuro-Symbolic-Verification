#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int mock_setegid(gid_t gid) {
    // Mock implementation for testing
    if (setegid(gid) != 0) {
        fprintf(stderr, "Failed to set egid\n");
        return -1;
    }
    return 0;
}

void function_bad(int input_gid) {
    int result;
    int user_id = getuid();
    
    if (user_id == 0) {
        result = mock_setegid(input_gid);
        if (result != 0) {
            fprintf(stderr, "Failed to set egid\n");
        }
        // Privileged operation performed but privileges not dropped
        printf("Privileged operation completed with gid: %d\n", input_gid);
    } else {
        printf("Not running as root, skipping privileged operation\n");
    }
}

void function_good(int input_gid) {
    int result;
    int user_id = getuid();
    
    if (user_id == 0) {
        // Perform operation with elevated privileges
        result = mock_setegid(input_gid);
        if (result != 0) {
            fprintf(stderr, "Failed to set egid\n");
        }
        // Drop privileges after operation
        result = mock_setegid(1000); // Drop to regular user gid
        if (result != 0) {
            fprintf(stderr, "Failed to drop privileges\n");
        }
        printf("Operation completed with privileges dropped\n");
    } else {
        printf("Not running as root, skipping privileged operation\n");
    }
}

int main(int argc, char *argv[]) {
    int input_gid = 1001;
    
    if (argc > 1) {
        input_gid = atoi(argv[1]);
    }
    
    function_bad(input_gid);
    function_good(input_gid);
    
    return 0;
}
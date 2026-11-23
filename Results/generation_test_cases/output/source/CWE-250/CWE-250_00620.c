#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    gid_t target_gid = (gid_t)input;
    
    setegid(target_gid);
    
    if (target_gid == 0) {
        printf("Running with root privileges\n");
    } else {
        printf("Running with gid %d\n", target_gid);
    }
    
    // Privileged operation performed but privileges not dropped
    // This is the vulnerability: unnecessary privileges retained
    printf("Performing privileged operation\n");
}

void function_good(int input) {
    gid_t target_gid = (gid_t)input;
    
    // Check if we're already running with the target gid
    if (getegid() == target_gid) {
        return; // No need to change privileges
    }
    
    setegid(target_gid);
    
    // Privileged operation performed, but then privileges dropped
    printf("Performing operation with necessary privileges\n");
    
    // Drop privileges back to original
    if (target_gid != 0) {
        setegid(0); // Drop back to root if needed, or to a safe gid
    }
}

int main(int argc, char *argv[]) {
    int input = 1000;
    
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
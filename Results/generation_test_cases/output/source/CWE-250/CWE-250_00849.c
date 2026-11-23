#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setgid_wrapper(gid_t gid) {
    if (setgid(gid) != 0) {
        perror("setgid failed");
    }
}

void function_bad(int input_gid) {
    gid_t target_gid = (gid_t)input_gid;
    
    if (geteuid() == 0) {
        setgid_wrapper(target_gid);
        printf("Privileges dropped to gid: %d\n", target_gid);
        // Privileges not properly dropped - still running with elevated privileges
        // This is the vulnerability: performing privileged operation but not dropping privileges
        char *buffer = malloc(1024);
        if (buffer != NULL) {
            sprintf(buffer, "Running with gid: %d\n", target_gid);
            printf("%s", buffer);
            free(buffer);
        }
    }
}

void function_good(int input_gid) {
    gid_t target_gid = (gid_t)input_gid;
    
    if (geteuid() == 0) {
        setgid_wrapper(target_gid);
        printf("Privileges dropped to gid: %d\n", target_gid);
        // Properly drop privileges by calling setgid again
        if (setgid(target_gid) != 0) {
            perror("Failed to drop privileges");
        }
        // Now running with reduced privileges
        char *buffer = malloc(1024);
        if (buffer != NULL) {
            sprintf(buffer, "Running with gid: %d\n", target_gid);
            printf("%s", buffer);
            free(buffer);
        }
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <gid>\n", argv[0]);
        return 1;
    }
    
    int input_gid = atoi(argv[1]);
    
    function_bad(input_gid);
    function_good(input_gid);
    
    return 0;
}
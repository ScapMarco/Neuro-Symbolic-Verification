#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int gid) {
    setgid(gid);
    printf("Privilege escalated to gid: %d\n", gid);
    // Vulnerability: Privilege escalation without dropping privileges
    // Sensitive operation performed here
    char *buffer = malloc(1024);
    if (buffer != NULL) {
        sprintf(buffer, "test_data_for_gid_%d", gid);
        printf("Buffer content: %s\n", buffer);
        free(buffer);
    }
}

void function_good(int gid) {
    // Safe operation: setgid but then drop to a lower privilege
    setgid(gid);
    printf("Privilege escalated to gid: %d\n", gid);
    // Perform necessary operations
    char *buffer = malloc(1024);
    if (buffer != NULL) {
        sprintf(buffer, "test_data_for_gid_%d", gid);
        printf("Buffer content: %s\n", buffer);
        free(buffer);
    }
    // Drop privileges after use
    setgid(1000); // Drop to regular user gid
    printf("Privilege dropped to regular user\n");
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <gid_value>\n", argv[0]);
        return 1;
    }
    
    int gid = atoi(argv[1]);
    
    function_bad(gid);
    function_good(gid);
    
    return 0;
}
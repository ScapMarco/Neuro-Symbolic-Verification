#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void mock_setgid(gid_t gid) {
    // Mock implementation for testing
    if (setgid(gid) != 0) {
        perror("setgid failed");
    }
}

void function_bad(int input_gid) {
    gid_t target_gid = (gid_t)input_gid;
    
    // Privileged operation
    mock_setgid(target_gid);
    
    // Unnecessary privilege retention
    // Simulate some work after privilege elevation
    char buffer[100];
    FILE *fp = fopen("/etc/passwd", "r");
    if (fp != NULL) {
        fgets(buffer, sizeof(buffer), fp);
        fclose(fp);
    }
    
    // Privileges not dropped - vulnerable to privilege escalation
}

void function_good(int input_gid) {
    gid_t target_gid = (gid_t)input_gid;
    
    // Privileged operation
    mock_setgid(target_gid);
    
    // Drop privileges after use
    if (setgid(getgid()) != 0) {
        perror("Failed to drop privileges");
    }
    
    // Safe operation
    char buffer[100];
    FILE *fp = fopen("/tmp/safe_file", "r");
    if (fp != NULL) {
        fgets(buffer, sizeof(buffer), fp);
        fclose(fp);
    }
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
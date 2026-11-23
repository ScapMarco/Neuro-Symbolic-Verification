#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setresuid(uid_t uid, gid_t gid, uid_t suid) {
    // Mock implementation of setresuid for testing
    (void)uid;
    (void)gid;
    (void)suid;
}

void function_bad(char *input) {
    uid_t current_uid = getuid();
    uid_t target_uid = 0; // Trying to gain root privileges
    
    if (current_uid != 0) {
        setresuid(target_uid, target_uid, target_uid);
    }
    
    // Perform privileged operation
    FILE *fp = fopen(input, "r");
    if (fp != NULL) {
        fclose(fp);
    }
    
    // Privileges not dropped after operation
}

void function_good(char *input) {
    uid_t current_uid = getuid();
    uid_t target_uid = 1000; // Normal user ID
    
    // Perform operation with normal privileges
    FILE *fp = fopen(input, "r");
    if (fp != NULL) {
        fclose(fp);
    }
    
    // Drop privileges if needed
    if (current_uid == 0) {
        setresuid(target_uid, target_uid, target_uid);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("/etc/passwd");
    
    return 0;
}
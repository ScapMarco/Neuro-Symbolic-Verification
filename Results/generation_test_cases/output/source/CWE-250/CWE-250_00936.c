#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int seteuid(uid_t uid) {
    // Mock implementation for testing
    if (uid == 0) {
        printf("Setting effective UID to root\n");
    } else {
        printf("Setting effective UID to %d\n", uid);
    }
    return 0;
}

void function_bad(int input) {
    // Vulnerable code: seteuid called without dropping privileges
    seteuid(0);  // Gain root privileges
    printf("Performing privileged operation with root privileges\n");
    // Privileges not dropped after use
}

void function_good(int input) {
    // Safe code: seteuid called and privileges dropped
    seteuid(0);  // Gain root privileges
    printf("Performing privileged operation with root privileges\n");
    seteuid(1000);  // Drop privileges back to normal user
}

int main(int argc, char *argv[]) {
    int input = 0;
    
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
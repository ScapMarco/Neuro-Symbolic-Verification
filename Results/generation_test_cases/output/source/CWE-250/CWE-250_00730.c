#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(int uid) {
    setuid(uid);
    printf("Running with uid: %d\n", getuid());
    // Privileged operation performed
    char *buffer = malloc(100);
    if (buffer != NULL) {
        strcpy(buffer, "test");
        free(buffer);
    }
}

void function_good(int uid) {
    // Perform privileged operation
    setuid(uid);
    printf("Running with uid: %d\n", getuid());
    
    // Drop privileges after operation
    setuid(geteuid());
    
    // Safe operation
    char *buffer = malloc(100);
    if (buffer != NULL) {
        strcpy(buffer, "test");
        free(buffer);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    int uid = atoi(argv[1]);
    
    function_bad(uid);
    function_good(uid);
    
    return 0;
}
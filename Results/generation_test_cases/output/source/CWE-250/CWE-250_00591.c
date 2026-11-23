#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(int uid) {
    setuid(uid);
    printf("Running with uid: %d\n", getuid());
    // Privileged operation performed but privileges not dropped
    char *buffer = malloc(100);
    if (buffer != NULL) {
        strcpy(buffer, "test_data");
        printf("Buffer content: %s\n", buffer);
        free(buffer);
    }
}

void function_good(int uid) {
    // Set uid temporarily for operation
    setuid(uid);
    printf("Running with uid: %d\n", getuid());
    
    // Perform necessary privileged operation
    char *buffer = malloc(100);
    if (buffer != NULL) {
        strcpy(buffer, "test_data");
        printf("Buffer content: %s\n", buffer);
        free(buffer);
    }
    
    // Drop privileges after operation
    setuid(geteuid());
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        printf("Usage: %s <uid>\n", argv[0]);
        return 1;
    }
    
    int uid = atoi(argv[1]);
    function_bad(uid);
    function_good(uid);
    return 0;
}
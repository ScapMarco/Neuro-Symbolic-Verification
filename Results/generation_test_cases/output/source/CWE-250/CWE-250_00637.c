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
    // Perform operation with necessary privileges
    printf("Running with uid: %d\n", getuid());
    char *buffer = malloc(100);
    if (buffer != NULL) {
        strcpy(buffer, "test");
        free(buffer);
    }
    // Drop privileges if needed
    if (setuid(uid) != 0) {
        printf("Failed to drop privileges\n");
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    int input_uid = atoi(argv[1]);
    function_bad(input_uid);
    function_good(input_uid);
    return 0;
}
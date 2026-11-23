#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int uid) {
    setuid(uid);
    printf("Running with uid: %d\n", getuid());
}

void function_good(int uid) {
    if (setuid(uid) != 0) {
        printf("Failed to set uid\n");
        return;
    }
    if (setuid(0) != 0) {
        printf("Failed to drop privileges\n");
        return;
    }
    printf("Running with uid: %d\n", getuid());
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
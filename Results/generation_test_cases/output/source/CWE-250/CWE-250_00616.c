#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/stat.h>
#include <string.h>

void function_bad(char *path) {
    struct stat sb;
    if (stat(path, &sb) == 0) {
        if (sb.st_uid == 0) {
            chroot(path);
            printf("Changed root to %s\n", path);
        }
    }
}

void function_good(char *path) {
    struct stat sb;
    if (stat(path, &sb) == 0) {
        if (sb.st_uid == 0) {
            chroot(path);
            if (setuid(1000) == -1) {
                printf("Failed to drop privileges\n");
            }
            printf("Changed root to %s and dropped privileges\n", path);
        }
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        printf("Usage: %s <path>\n", argv[0]);
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
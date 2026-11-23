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
        }
    }
}

void function_good(char *path) {
    struct stat sb;
    if (stat(path, &sb) == 0) {
        if (sb.st_uid == 0) {
            if (getuid() == 0) {
                chroot(path);
                setuid(1000);
                setgid(1000);
            }
        }
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("/tmp");
    }
    function_good("/tmp");
    return 0;
}
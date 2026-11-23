#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

int chroot(const char *path);

void function_bad(char *path) {
    if (getuid() == 0) {
        chroot(path);
        // Privileges not dropped after chroot
        printf("Changed root to %s\n", path);
    }
}

void function_good(char *path) {
    if (getuid() == 0) {
        chroot(path);
        // Drop privileges after chroot
        setuid(1000);
        setgid(1000);
        printf("Changed root to %s\n", path);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("/tmp");
    return 0;
}
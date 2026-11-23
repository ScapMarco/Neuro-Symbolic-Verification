#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(char *path) {
    if (geteuid() == 0) {
        chroot(path);
        // Privileges not dropped after chroot
        int fd = open("/etc/passwd", O_RDONLY);
        if (fd != -1) {
            close(fd);
        }
    }
}

void function_good(char *path) {
    if (geteuid() == 0) {
        chroot(path);
        // Drop privileges after chroot
        if (setuid(1000) != 0) {
            // Handle error
        }
        int fd = open("/etc/passwd", O_RDONLY);
        if (fd != -1) {
            close(fd);
        }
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
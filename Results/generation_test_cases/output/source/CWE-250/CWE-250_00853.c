#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(char *path) {
    if (geteuid() == 0) {
        chroot(path);
        chdir("/");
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
        chdir("/");
        // Privileges dropped after chroot
        setuid(getuid());
        setgid(getgid());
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
    function_good(argv[1]);
    return 0;
}
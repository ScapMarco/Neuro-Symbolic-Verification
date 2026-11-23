#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(int fd) {
    char *root_path = "/tmp/jail";
    if (mkdir(root_path, 0755) == -1) {
        return;
    }
    if (chroot(root_path) == -1) {
        return;
    }
    setresuid(1000, 1000, 1000);
}

void function_good(int fd) {
    char *root_path = "/tmp/jail";
    if (mkdir(root_path, 0755) == -1) {
        return;
    }
    if (chroot(root_path) == -1) {
        return;
    }
    if (chdir("/") == -1) {
        return;
    }
    setresuid(1000, 1000, 1000);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    int fd = open(argv[1], O_RDONLY);
    function_bad(fd);
    function_good(fd);
    close(fd);
    return 0;
}
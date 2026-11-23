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
    seteuid(0);
    close(fd);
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
    seteuid(0);
    close(fd);
}

int main(int argc, char *argv[]) {
    int fd = open("/dev/null", O_RDONLY);
    function_bad(fd);
    function_good(fd);
    return 0;
}
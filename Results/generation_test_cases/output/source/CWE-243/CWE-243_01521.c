#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(int fd) {
    char *root_path = "/tmp/jail";
    mkdir(root_path, 0755);
    chroot(root_path);
    seteuid(0);
    int new_fd = open("/etc/passwd", O_RDONLY);
    close(new_fd);
}

void function_good(int fd) {
    char *root_path = "/tmp/jail";
    mkdir(root_path, 0755);
    chroot(root_path);
    chdir("/");
    seteuid(0);
    int new_fd = open("/etc/passwd", O_RDONLY);
    close(new_fd);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(0);
    function_good(0);
    return 0;
}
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
    setresuid(1000, 1000, 1000);
}

void function_good(int fd) {
    char *root_path = "/tmp/jail";
    mkdir(root_path, 0755);
    chroot(root_path);
    chdir("/");
    setresuid(1000, 1000, 1000);
}

int main(int argc, char *argv[]) {
    int fd = open(argv[1], O_RDONLY);
    function_bad(fd);
    function_good(fd);
    close(fd);
    return 0;
}
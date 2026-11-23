#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(int fd) {
    char *root_path = "/tmp/jail";
    mkdir(root_path, 0755);
    chroot(root_path);
    setreuid(1000, 1000);
}

void function_good(int fd) {
    char *root_path = "/tmp/jail";
    mkdir(root_path, 0755);
    chroot(root_path);
    chdir("/");
    setreuid(1000, 1000);
}

int main(int argc, char *argv[]) {
    int fd = open("/tmp/testfile", O_CREAT | O_WRONLY, 0644);
    function_bad(fd);
    function_good(fd);
    close(fd);
    return 0;
}
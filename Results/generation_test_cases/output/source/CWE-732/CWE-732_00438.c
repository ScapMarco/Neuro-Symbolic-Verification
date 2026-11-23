#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>

void function_bad(int argc, char *argv[]) {
    int fd;
    if (argc > 1) {
        fd = open(argv[1], O_CREAT | O_WRONLY, 0644);
        if (fd != -1) {
            chmod(argv[1], 0777);
            close(fd);
        }
    }
}

void function_good(int argc, char *argv[]) {
    int fd;
    if (argc > 1) {
        fd = open(argv[1], O_CREAT | O_WRONLY, 0644);
        if (fd != -1) {
            chmod(argv[1], 0600);
            close(fd);
        }
    }
}

int main(int argc, char *argv[]) {
    function_bad(argc, argv);
    function_good(argc, argv);
    return 0;
}
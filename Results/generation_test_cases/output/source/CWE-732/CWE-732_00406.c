#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <sys/stat.h>

void function_bad(int argc, char *argv[]) {
    if (argc < 2) return;
    int fd = open(argv[1], O_CREAT | O_WRONLY, 0777);
    if (fd != -1) {
        write(fd, "test", 4);
        close(fd);
    }
}

void function_good(int argc, char *argv[]) {
    if (argc < 2) return;
    int fd = open(argv[1], O_CREAT | O_WRONLY, 0600);
    if (fd != -1) {
        write(fd, "test", 4);
        close(fd);
    }
}

int main(int argc, char *argv[]) {
    function_bad(argc, argv);
    function_good(argc, argv);
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <unistd.h>

void function_bad(int arg) {
    int fd;
    fd = open("/tmp/vulnerable_file", O_CREAT | O_WRONLY, 0666);
    if (fd != -1) {
        write(fd, "test data", 9);
        close(fd);
    }
}

void function_good(int arg) {
    int fd;
    fd = open("/tmp/safe_file", O_CREAT | O_WRONLY, 0600);
    if (fd != -1) {
        write(fd, "test data", 9);
        close(fd);
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad(atoi(argv[1]));
    } else {
        function_bad(0);
    }
    function_good(0);
    return 0;
}
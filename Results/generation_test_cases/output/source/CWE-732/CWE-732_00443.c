#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <fcntl.h>
#include <unistd.h>

void function_bad(int arg) {
    int fd;
    fd = open("vulnerable_file.txt", O_CREAT | O_WRONLY, 0666);
    if (fd != -1) {
        chmod("vulnerable_file.txt", 0777);
        close(fd);
    }
}

void function_good(int arg) {
    int fd;
    fd = open("safe_file.txt", O_CREAT | O_WRONLY, 0600);
    if (fd != -1) {
        chmod("safe_file.txt", 0600);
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
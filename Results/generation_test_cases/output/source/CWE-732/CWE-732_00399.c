#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <unistd.h>
#include <string.h>
#include <fcntl.h>

void function_bad(const char *filename) {
    int fd = open(filename, O_CREAT | O_WRONLY, 0777);
    if (fd != -1) {
        chmod(filename, 0777);
        close(fd);
    }
}

void function_good(const char *filename) {
    int fd = open(filename, O_CREAT | O_WRONLY, 0600);
    if (fd != -1) {
        chmod(filename, 0600);
        close(fd);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("/tmp/safe_file.txt");
    return 0;
}
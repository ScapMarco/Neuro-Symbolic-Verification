#include <stdio.h>
#include <stdlib.h>
#include <sys/stat.h>
#include <unistd.h>
#include <fcntl.h>

int function_bad(const char* path) {
    int fd = open(path, O_CREAT | O_WRONLY, 0777);
    if (fd == -1) {
        return -1;
    }
    close(fd);
    chmod(path, 0777);
    return 0;
}

int function_good(const char* path) {
    int fd = open(path, O_CREAT | O_WRONLY, 0600);
    if (fd == -1) {
        return -1;
    }
    close(fd);
    chmod(path, 0600);
    return 0;
}

int main(int argc, char** argv) {
    if (argc != 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("/tmp/safe_file");
    return 0;
}
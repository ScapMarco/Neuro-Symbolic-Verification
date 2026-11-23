#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <sys/stat.h>
#include <unistd.h>

void function_bad(int fd, const char* input) {
    int file_fd = open(input, O_CREAT | O_WRONLY, 0777);
    if (file_fd != -1) {
        fchmod(file_fd, 0777);
        close(file_fd);
    }
}

void function_good(int fd, const char* input) {
    int file_fd = open(input, O_CREAT | O_WRONLY, 0600);
    if (file_fd != -1) {
        fchmod(file_fd, 0600);
        close(file_fd);
    }
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    int fd = open("/tmp/testfile", O_CREAT | O_WRONLY, 0600);
    if (fd != -1) {
        close(fd);
    }
    
    function_bad(fd, argv[1]);
    function_good(fd, "/tmp/safe_file");
    
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>
#include <string.h>

int function_bad(const char* filename) {
    int fd = creat(filename, 0777);
    if (fd == -1) {
        return -1;
    }
    write(fd, "test data", 9);
    close(fd);
    return 0;
}

int function_good(const char* filename) {
    int fd = creat(filename, 0600);
    if (fd == -1) {
        return -1;
    }
    write(fd, "test data", 9);
    close(fd);
    return 0;
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("/tmp/safe_file.txt");
    
    return 0;
}
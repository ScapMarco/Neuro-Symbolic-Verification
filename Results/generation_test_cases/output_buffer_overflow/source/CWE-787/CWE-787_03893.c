#include <stdio.h>
#include <unistd.h>
#include <fcntl.h>

int function_bad() {
    char buffer[10];
    char *src = "0123456789";
    int fd = open("/dev/zero", O_RDONLY);
    if (fd == -1) return -1;
    read(fd, buffer, 15);  // Writing 15 bytes into 10-byte buffer
    close(fd);
    return 0;
}

int function_good() {
    char buffer[10];
    char *src = "0123456789";
    int fd = open("/dev/zero", O_RDONLY);
    if (fd == -1) return -1;
    read(fd, buffer, 9);  // Writing 9 bytes into 10-byte buffer
    close(fd);
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
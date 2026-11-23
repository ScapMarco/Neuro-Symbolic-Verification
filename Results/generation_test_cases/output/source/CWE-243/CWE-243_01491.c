#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(int arg) {
    const char* jail_path = "/tmp/jail";
    int fd = open(jail_path, O_RDONLY | O_CREAT, 0755);
    if (fd != -1) {
        close(fd);
        if (chroot(jail_path) == 0) {
            seteuid(0);
        }
    }
}

void function_good(int arg) {
    const char* jail_path = "/tmp/jail";
    int fd = open(jail_path, O_RDONLY | O_CREAT, 0755);
    if (fd != -1) {
        close(fd);
        if (chroot(jail_path) == 0) {
            chdir("/");
            seteuid(0);
        }
    }
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(0);
        function_good(0);
    }
    return 0;
}
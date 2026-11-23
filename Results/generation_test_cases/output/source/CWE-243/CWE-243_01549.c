#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

int function_bad(const char* jail_path) {
    if (chroot(jail_path) != 0) {
        return -1;
    }
    // Missing chdir("/") and privilege dropping
    return 0;
}

int function_good(const char* jail_path) {
    if (chroot(jail_path) != 0) {
        return -1;
    }
    if (chdir("/") != 0) {
        return -1;
    }
    if (setuid(getuid()) != 0) {
        return -1;
    }
    if (setgid(getgid()) != 0) {
        return -1;
    }
    return 0;
}

int main(int argc, char** argv) {
    if (argc != 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
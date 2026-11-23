#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(char *root_path) {
    if (chroot(root_path) == 0) {
        seteuid(0);
    }
}

void function_good(char *root_path) {
    if (chroot(root_path) == 0) {
        chdir("/");
        seteuid(0);
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(char *root_path) {
    chroot(root_path);
    // Missing chdir("/") and privilege dropping
}

void function_good(char *root_path) {
    chroot(root_path);
    chdir("/");
    setuid(getuid());
    setgid(getgid());
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(char *path) {
    if (geteuid() == 0) {
        chroot(path);
        chdir("/");
        printf("Changed root to %s\n", path);
    }
}

void function_good(char *path) {
    if (geteuid() == 0) {
        chroot(path);
        chdir("/");
        setuid(getuid());
        setgid(getgid());
        printf("Changed root to %s and dropped privileges\n", path);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <path>\n", argv[0]);
        exit(1);
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
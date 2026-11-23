#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(char *path) {
    uid_t uid = getuid();
    gid_t gid = getgid();
    
    if (uid == 0) {
        chroot(path);
        // Privileges not dropped after chroot
        printf("Changed root to %s\n", path);
    }
}

void function_good(char *path) {
    uid_t uid = getuid();
    gid_t gid = getgid();
    
    if (uid == 0) {
        chroot(path);
        // Drop privileges after chroot
        setuid(1000);
        setgid(1000);
        printf("Changed root to %s and dropped privileges\n", path);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("/tmp");
    
    return 0;
}
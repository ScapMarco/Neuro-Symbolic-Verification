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
        // This is the vulnerability: chroot performed with unnecessary privileges
        int fd = open("/etc/passwd", O_RDONLY);
        if (fd != -1) {
            close(fd);
        }
    }
}

void function_good(char *path) {
    uid_t uid = getuid();
    gid_t gid = getgid();
    
    if (uid == 0) {
        chroot(path);
        // Privileges properly dropped after chroot
        if (setuid(1000) != 0 || setgid(1000) != 0) {
            // Handle error
        }
        // Now operating with reduced privileges
        int fd = open("/etc/passwd", O_RDONLY);
        if (fd != -1) {
            close(fd);
        }
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
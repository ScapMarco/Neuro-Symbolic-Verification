#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>

void function_bad() {
    if (geteuid() != 0) {
        return;
    }
    chroot("/tmp/jail");
    seteuid(1000);
}

void function_good() {
    if (geteuid() != 0) {
        return;
    }
    chroot("/tmp/jail");
    chdir("/");
    seteuid(1000);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad();
    function_good();
    return 0;
}
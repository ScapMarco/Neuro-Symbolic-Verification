#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad() {
    if (geteuid() == 0) {
        chroot("/tmp/jail");
        setreuid(1000, 1000);
    }
}

void function_good() {
    if (geteuid() == 0) {
        chroot("/tmp/jail");
        chdir("/");
        setreuid(1000, 1000);
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad();
    }
    function_good();
    return 0;
}
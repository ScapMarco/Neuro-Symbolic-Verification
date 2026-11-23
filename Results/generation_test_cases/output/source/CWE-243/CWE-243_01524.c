#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad() {
    if (chroot("/tmp/jail") == 0) {
        setuid(0);
    }
}

void function_good() {
    if (chroot("/tmp/jail") == 0) {
        chdir("/");
        setuid(0);
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad();
    }
    function_good();
    return 0;
}
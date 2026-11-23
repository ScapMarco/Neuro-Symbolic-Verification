#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad() {
    chroot("/tmp/jail");
    setreuid(1000, 1000);
}

void function_good() {
    chroot("/tmp/jail");
    chdir("/");
    setreuid(1000, 1000);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad();
    function_good();
    return 0;
}
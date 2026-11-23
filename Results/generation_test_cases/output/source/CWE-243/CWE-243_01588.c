#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad() {
    const char* jail_path = "/tmp/jail";
    mkdir(jail_path, 0755);
    chroot(jail_path);
    setresuid(1000, 1000, 1000);
}

void function_good() {
    const char* jail_path = "/tmp/jail";
    mkdir(jail_path, 0755);
    chroot(jail_path);
    chdir("/");
    setresuid(1000, 1000, 1000);
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad();
    function_good();
    return 0;
}
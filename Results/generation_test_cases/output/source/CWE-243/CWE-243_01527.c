#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad() {
    const char* jailpath = "/tmp/jail";
    mkdir(jailpath, 0755);
    chroot(jailpath);
    setresuid(1000, 1000, 1000);
}

void function_good() {
    const char* jailpath = "/tmp/jail";
    mkdir(jailpath, 0755);
    chroot(jailpath);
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
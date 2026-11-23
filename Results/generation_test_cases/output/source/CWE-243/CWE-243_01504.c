#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>

void function_bad() {
    const char* new_root = "/tmp/jail";
    if (chroot(new_root) == 0) {
        // Missing chdir("/") and seteuid() calls
        // This leaves the process in a vulnerable state
    }
}

void function_good() {
    const char* new_root = "/tmp/jail";
    if (chroot(new_root) == 0) {
        chdir("/");
        seteuid(0);
    }
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    function_bad();
    function_good();
    return 0;
}
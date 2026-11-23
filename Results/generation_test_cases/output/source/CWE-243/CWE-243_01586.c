#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>

void function_bad() {
    const char* jail_path = "/tmp/jail";
    if (chroot(jail_path) == 0) {
        // Missing chdir("/") and setuid() calls
        // This allows escape from the jail
    }
}

void function_good() {
    const char* jail_path = "/tmp/jail";
    if (chroot(jail_path) == 0) {
        chdir("/");
        setuid(1000);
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
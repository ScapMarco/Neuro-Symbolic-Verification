#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>

void function_bad(const char* root_path) {
    if (chroot(root_path) == 0) {
        // Missing chdir("/") and setuid() calls
        // This allows escape from the jail
    }
}

void function_good(const char* root_path) {
    if (chroot(root_path) == 0) {
        chdir("/");
        setuid(0);
    }
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
#include <unistd.h>
#include <sys/types.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <errno.h>

void function_bad(const char* root_path) {
    if (chroot(root_path) != 0) {
        exit(EXIT_FAILURE);
    }
    // Missing chdir("/") and seteuid() calls - vulnerable to escape
}

void function_good(const char* root_path) {
    if (chroot(root_path) != 0) {
        exit(EXIT_FAILURE);
    }
    if (chdir("/") != 0) {
        exit(EXIT_FAILURE);
    }
    if (seteuid(0) != 0) {
        exit(EXIT_FAILURE);
    }
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        exit(EXIT_FAILURE);
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
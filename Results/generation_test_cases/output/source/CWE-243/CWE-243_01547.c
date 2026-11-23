#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

void function_bad(const char* root_path) {
    if (chroot(root_path) == 0) {
        // Missing chdir("/") to change working directory to new root
        // Missing privilege drop with setuid(0) or similar
        // Vulnerable to escape from chroot jail
        chdir(root_path); // This is the sink, but not in correct sequence
    }
}

void function_good(const char* root_path) {
    if (chroot(root_path) == 0) {
        // Correct sequence: chroot first, then change directory, then drop privileges
        chdir("/"); // Correctly change to new root directory
        // Drop privileges by setting uid to non-root user
        setuid(1000); // Example: drop to user ID 1000
    }
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
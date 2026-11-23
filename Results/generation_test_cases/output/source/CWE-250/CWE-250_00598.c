#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    gid_t current_gid = getegid();
    setegid(input);
    printf("Privilege escalated to gid: %d\n", input);
    // Vulnerability: privileged operation performed but privileges not dropped
    // The program performs privileged operation via setegid but does not drop privileges afterward
    // This allows subsequent operations to run with elevated privileges
    setegid(current_gid); // This line is intentionally omitted to demonstrate the vulnerability
}

void function_good(int input) {
    gid_t current_gid = getegid();
    setegid(input);
    printf("Privilege escalated to gid: %d\n", input);
    // Safe: privileges are dropped after use
    setegid(current_gid);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    int input = atoi(argv[1]);
    function_bad(input);
    function_good(input);
    return 0;
}
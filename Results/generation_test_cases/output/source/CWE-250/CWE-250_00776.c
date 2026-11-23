#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    gid_t current_gid = getegid();
    setegid(input);
    printf("Privilege escalated to gid: %d\n", input);
    // Privilege not dropped after use
}

void function_good(int input) {
    gid_t current_gid = getegid();
    setegid(input);
    printf("Privilege escalated to gid: %d\n", input);
    setegid(current_gid); // Privilege dropped safely
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    int input = atoi(argv[1]);
    function_bad(input);
    function_good(input);
    return 0;
}
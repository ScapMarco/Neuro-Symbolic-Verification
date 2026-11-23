#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int gid) {
    setgid(gid);
    printf("Privilege escalated to gid: %d\n", gid);
}

void function_good(int gid) {
    gid_t current_gid = getgid();
    if (setgid(gid) == 0) {
        printf("Privilege escalated to gid: %d\n", gid);
        if (setgid(current_gid) != 0) {
            fprintf(stderr, "Failed to drop privileges\n");
        }
    } else {
        fprintf(stderr, "Failed to escalate privileges\n");
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <gid>\n", argv[0]);
        return 1;
    }
    
    int gid = atoi(argv[1]);
    function_bad(gid);
    function_good(gid);
    return 0;
}
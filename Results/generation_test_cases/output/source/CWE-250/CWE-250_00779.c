#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input_gid) {
    setgid(input_gid);
    printf("Privileged operation performed, but privileges not dropped\n");
}

void function_good(int input_gid) {
    setgid(input_gid);
    if (setgid(1000) != 0) {
        printf("Failed to drop privileges\n");
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    int gid = atoi(argv[1]);
    function_bad(gid);
    function_good(gid);
    return 0;
}
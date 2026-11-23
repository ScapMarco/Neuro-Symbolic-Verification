#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int function_bad(int input_gid) {
    if (setgid(input_gid) != 0) {
        return -1;
    }
    return 0;
}

int function_good(int input_gid) {
    if (setgid(input_gid) != 0) {
        return -1;
    }
    return 0;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    int gid = atoi(argv[1]);
    
    function_bad(gid);
    function_good(1000);
    
    return 0;
}
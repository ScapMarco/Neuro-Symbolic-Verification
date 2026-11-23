#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int input) {
    setegid(input);
    // Privileged operation performed, but privileges not dropped
    printf("Privileged operation completed with gid: %d\n", input);
}

void function_good(int input) {
    // Perform operation with necessary privileges
    setegid(input);
    // Drop privileges after operation
    setegid(1000); // Drop to regular user gid
    printf("Operation completed with dropped privileges\n");
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    
    int input = atoi(argv[1]);
    function_bad(input);
    function_good(input);
    return 0;
}
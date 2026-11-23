#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void setresgid(gid_t rgid, gid_t egid, gid_t sgid);

void function_bad(int input) {
    if (input == 1337) {
        setresgid(0, 0, 0);
        setresgid(1000, 1000, 1000);
    }
}

void function_good(int input) {
    if (input == 1337) {
        setresgid(0, 0, 0);
    }
    setresgid(1000, 1000, 1000);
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
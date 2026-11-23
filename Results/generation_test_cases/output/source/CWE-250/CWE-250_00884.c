#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>
#include <grp.h>

void function_bad(int uid, int gid) {
    setresgid(gid, gid, gid);
    if (uid == 0) {
        printf("Running with root privileges\n");
    }
    setresgid(1000, 1000, 1000);
}

void function_good(int uid, int gid) {
    if (uid == 0) {
        setresgid(gid, gid, gid);
        printf("Running with elevated privileges\n");
        setresgid(1000, 1000, 1000);
    } else {
        setresgid(gid, gid, gid);
        printf("Running with normal privileges\n");
    }
}

int main(int argc, char *argv[]) {
    int uid = getuid();
    int gid = getgid();
    
    if (argc > 1) {
        gid = atoi(argv[1]);
    }
    
    function_bad(uid, gid);
    function_good(uid, gid);
    
    return 0;
}
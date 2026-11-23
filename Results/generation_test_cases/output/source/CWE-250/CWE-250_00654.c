#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>
#include <grp.h>

void setresgid(gid_t rgid, gid_t egid, gid_t sgid);

void function_bad(int input) {
    struct passwd *pwd;
    gid_t gid;
    
    pwd = getpwnam("nobody");
    if (pwd == NULL) {
        return;
    }
    
    gid = pwd->pw_gid;
    
    setresgid(gid, gid, gid);
    
    if (input > 0) {
        setresgid(0, 0, 0);
    }
}

void function_good(int input) {
    struct passwd *pwd;
    gid_t gid;
    
    pwd = getpwnam("nobody");
    if (pwd == NULL) {
        return;
    }
    
    gid = pwd->pw_gid;
    
    setresgid(gid, gid, gid);
    
    if (input > 0) {
        setresgid(gid, gid, gid);
    }
}

int main(int argc, char *argv[]) {
    int input = 0;
    
    if (argc > 1) {
        input = atoi(argv[1]);
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
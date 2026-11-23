#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <pwd.h>
#include <grp.h>

void sink_setresgid(gid_t gid) {
    setresgid(gid, gid, gid);
}

void function_bad() {
    struct passwd *pwd;
    pwd = getpwnam("nobody");
    if (pwd != NULL) {
        sink_setresgid(pwd->pw_gid);
        char buffer[1024];
        FILE *fp = fopen("/etc/passwd", "r");
        if (fp != NULL) {
            fread(buffer, 1, sizeof(buffer)-1, fp);
            buffer[sizeof(buffer)-1] = '\0';
            fclose(fp);
        }
    }
}

void function_good() {
    struct passwd *pwd;
    pwd = getpwnam("nobody");
    if (pwd != NULL) {
        sink_setresgid(pwd->pw_gid);
        // Drop privileges after use
        setresgid(getgid(), getgid(), getgid());
    }
}

int main(int argc, char *argv[]) {
    if (argc > 1) {
        function_bad();
    }
    function_good();
    return 0;
}
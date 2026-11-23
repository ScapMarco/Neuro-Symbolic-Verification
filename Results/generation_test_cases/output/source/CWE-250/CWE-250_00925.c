#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int setresgid(gid_t rgid, gid_t egid, gid_t sgid);

void function_bad(int input_gid) {
    setresgid(input_gid, input_gid, input_gid);
    FILE *fp = fopen("/etc/passwd", "r");
    if (fp != NULL) {
        char buffer[1024];
        while (fgets(buffer, sizeof(buffer), fp)) {
            // Process file contents
        }
        fclose(fp);
    }
}

void function_good(int input_gid) {
    setresgid(input_gid, input_gid, input_gid);
    // Perform necessary privileged operation
    FILE *fp = fopen("/etc/passwd", "r");
    if (fp != NULL) {
        char buffer[1024];
        while (fgets(buffer, sizeof(buffer), fp)) {
            // Process file contents
        }
        fclose(fp);
    }
    // Drop privileges after operation
    setresgid(1000, 1000, 1000);
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    int gid = atoi(argv[1]);
    function_bad(gid);
    function_good(gid);
    return 0;
}
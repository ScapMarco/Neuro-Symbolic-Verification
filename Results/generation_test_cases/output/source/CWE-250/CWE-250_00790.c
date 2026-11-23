#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void function_bad(int gid) {
    setgid(gid);
    FILE *fp = fopen("/etc/passwd", "r");
    if (fp) {
        char buffer[1024];
        while (fgets(buffer, sizeof(buffer), fp)) {
            // Process file content
        }
        fclose(fp);
    }
}

void function_good(int gid) {
    FILE *fp = fopen("/etc/passwd", "r");
    if (fp) {
        char buffer[1024];
        while (fgets(buffer, sizeof(buffer), fp)) {
            // Process file content
        }
        fclose(fp);
    }
    setgid(gid);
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
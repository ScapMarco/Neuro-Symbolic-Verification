#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void function_bad(int uid) {
    setuid(uid);
    printf("Running with uid: %d\n", getuid());
    // Privileged operation performed
    FILE *fp = fopen("/etc/shadow", "r");
    if (fp) {
        char buffer[1024];
        if (fgets(buffer, sizeof(buffer), fp)) {
            printf("Read from shadow: %s", buffer);
        }
        fclose(fp);
    }
}

void function_good(int uid) {
    // Perform operation with necessary privileges
    FILE *fp = fopen("/etc/passwd", "r");
    if (fp) {
        char buffer[1024];
        if (fgets(buffer, sizeof(buffer), fp)) {
            printf("Read from passwd: %s", buffer);
        }
        fclose(fp);
    }
    // Drop privileges after operation
    setuid(uid);
    printf("Privileges dropped, running with uid: %d\n", getuid());
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    int input_uid = atoi(argv[1]);
    function_bad(input_uid);
    function_good(input_uid);
    return 0;
}
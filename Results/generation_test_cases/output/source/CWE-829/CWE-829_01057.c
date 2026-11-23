#include <stdio.h>
#include <stdlib.h>
#include <string.h>

FILE* popen(const char *command, const char *type);

void function_bad(char* user_input) {
    char command[256];
    snprintf(command, sizeof(command), "ls -l %s", user_input);
    FILE* fp = popen(command, "r");
    if (fp) {
        char buffer[1024];
        while (fgets(buffer, sizeof(buffer), fp) != NULL) {
            printf("%s", buffer);
        }
        pclose(fp);
    }
}

void function_good(char* safe_input) {
    char command[256];
    snprintf(command, sizeof(command), "ls -l /home/user/%s", safe_input);
    FILE* fp = popen(command, "r");
    if (fp) {
        char buffer[1024];
        while (fgets(buffer, sizeof(buffer), fp) != NULL) {
            printf("%s", buffer);
        }
        pclose(fp);
    }
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("default.txt");
    }
    function_good("safe.txt");
    return 0;
}
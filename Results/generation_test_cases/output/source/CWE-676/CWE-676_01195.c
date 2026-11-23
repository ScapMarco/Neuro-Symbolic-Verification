#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    char *ptr = input;
    
    while (*ptr != '\0') {
        if (*ptr == 'A') {
            ptr++;
            continue;
        }
        ptr++;
    }
    
    result = __sprintf_chk(buffer, 0, 99, "%s", input);
    return result;
}

int function_good(char *input) {
    char buffer[100];
    int result;
    
    if (strlen(input) >= 100) {
        return -1;
    }
    
    result = __sprintf_chk(buffer, 0, 99, "%s", input);
    return result;
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("safe_input");
    
    return 0;
}
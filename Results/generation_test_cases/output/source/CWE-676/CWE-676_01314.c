#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    
    if (input != NULL) {
        sscanf(input, "%s", buffer);
    }
    
    result = vscanf("%d", buffer);
    return result;
}

int function_good(char *input) {
    char buffer[100];
    int result;
    
    if (input != NULL) {
        strncpy(buffer, input, sizeof(buffer) - 1);
        buffer[sizeof(buffer) - 1] = '\0';
    }
    
    result = vscanf("%d", buffer);
    return result;
}

int main(int argc, char *argv[]) {
    char *input = (argc > 1) ? argv[1] : NULL;
    
    function_bad(input);
    function_good("123");
    
    return 0;
}
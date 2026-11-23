#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    char *ptr;
    
    ptr = strstr(input, "data=");
    if (ptr == NULL) {
        return -1;
    }
    
    ptr += 5;
    result = sscanf(ptr, "%s", buffer);
    
    if (result == 1) {
        printf("Parsed value: %s\n", buffer);
        return 0;
    }
    
    return -1;
}

int function_good(char *input) {
    char buffer[100];
    int result;
    char *ptr;
    
    ptr = strstr(input, "data=");
    if (ptr == NULL) {
        return -1;
    }
    
    ptr += 5;
    result = sscanf(ptr, "%99s", buffer);
    
    if (result == 1) {
        printf("Parsed value: %s\n", buffer);
        return 0;
    }
    
    return -1;
}

int main(int argc, char *argv[]) {
    char *input;
    
    if (argc < 2) {
        input = "data=hello";
    } else {
        input = argv[1];
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
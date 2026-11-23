#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    char *ptr = (char*)malloc(200);
    if (ptr == NULL) return -1;
    
    sprintf(ptr, "%s", input);
    sprintf(buffer, "%s", ptr);
    free(ptr);
    return 0;
}

int function_good(char *input) {
    char buffer[100];
    char *ptr = (char*)malloc(200);
    if (ptr == NULL) return -1;
    
    snprintf(ptr, 200, "%s", input);
    snprintf(buffer, 100, "%s", ptr);
    free(ptr);
    return 0;
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good("safe_input");
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100];
    char *ptr = malloc(200);
    if (ptr == NULL) return;
    
    strcpy(ptr, input);
    __memcpy_chk(buffer, ptr, strlen(input) + 1, 100);
    free(ptr);
}

void function_good(char *input) {
    char buffer[100];
    char *ptr = malloc(200);
    if (ptr == NULL) return;
    
    strcpy(ptr, input);
    size_t len = strlen(input) + 1;
    if (len <= 100) {
        __memcpy_chk(buffer, ptr, len, 100);
    }
    free(ptr);
}

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
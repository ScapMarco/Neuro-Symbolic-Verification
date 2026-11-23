#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char *input) {
    char buffer[100];
    char *dynamic_buffer = malloc(200);
    if (dynamic_buffer == NULL) return;
    
    strcpy(buffer, "Initial data");
    strcat(buffer, input);
    
    __memmove_chk(dynamic_buffer, buffer, strlen(buffer) + 1, 200);
    free(dynamic_buffer);
}

void function_good(char *input) {
    char buffer[100];
    char *dynamic_buffer = malloc(200);
    if (dynamic_buffer == NULL) return;
    
    strcpy(buffer, "Initial data");
    strcat(buffer, input);
    
    size_t len = strlen(buffer) + 1;
    if (len <= 200) {
        __memmove_chk(dynamic_buffer, buffer, len, 200);
    }
    free(dynamic_buffer);
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good(argv[1]);
    return 0;
}
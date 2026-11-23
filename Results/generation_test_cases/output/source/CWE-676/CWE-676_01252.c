#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(char* input) {
    char buffer[100];
    char* ptr = (char*)malloc(200);
    if (ptr == NULL) return;
    
    sprintf(ptr, "%s", input);
    sprintf(buffer, "%s", ptr);
    printf("%s\n", buffer);
    free(ptr);
}

void function_good(char* input) {
    char buffer[100];
    char* ptr = (char*)malloc(200);
    if (ptr == NULL) return;
    
    snprintf(ptr, 200, "%s", input);
    snprintf(buffer, 100, "%s", ptr);
    printf("%s\n", buffer);
    free(ptr);
}

int main(int argc, char** argv) {
    if (argc > 1) {
        function_bad(argv[1]);
    } else {
        function_bad("test");
    }
    function_good("test");
    return 0;
}
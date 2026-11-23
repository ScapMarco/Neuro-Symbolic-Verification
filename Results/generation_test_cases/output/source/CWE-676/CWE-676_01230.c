#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    char *dest = (char*)malloc(100);
    if (dest == NULL) return -1;
    
    wcpncpy(dest, input, 50);
    printf("%s\n", dest);
    free(dest);
    return 0;
}

int function_good(char *input) {
    char buffer[100];
    char *dest = (char*)malloc(100);
    if (dest == NULL) return -1;
    
    wcpncpy(dest, input, 50);
    dest[49] = '\0';
    printf("%s\n", dest);
    free(dest);
    return 0;
}

int main(int argc, char **argv) {
    if (argc < 2) return 1;
    function_bad(argv[1]);
    function_good("safe_input");
    return 0;
}
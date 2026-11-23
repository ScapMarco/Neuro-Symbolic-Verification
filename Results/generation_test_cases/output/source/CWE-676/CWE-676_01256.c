#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t* input) {
    char buffer[100];
    size_t result;
    const wchar_t* src = input;
    
    result = wcsrtombs(buffer, &src, sizeof(buffer), NULL);
    if (result == (size_t)-1) {
        fprintf(stderr, "Conversion failed\n");
        return;
    }
    printf("Converted string: %s\n", buffer);
}

void function_good(wchar_t* input) {
    char buffer[100];
    size_t result;
    const wchar_t* src = input;
    
    if (input == NULL) {
        return;
    }
    
    result = wcsrtombs(buffer, &src, sizeof(buffer), NULL);
    if (result == (size_t)-1) {
        fprintf(stderr, "Conversion failed\n");
        return;
    }
    printf("Converted string: %s\n", buffer);
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    
    wchar_t* wide_input = malloc(sizeof(wchar_t) * (strlen(argv[1]) + 1));
    if (wide_input == NULL) {
        return 1;
    }
    
    mbstowcs(wide_input, argv[1], strlen(argv[1]) + 1);
    function_bad(wide_input);
    function_good(wide_input);
    
    free(wide_input);
    return 0;
}
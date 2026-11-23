#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>

void function_bad(wchar_t* input) {
    char buffer[100];
    size_t result = wcstombs(buffer, input, 100);
    if (result == (size_t)-1) {
        printf("Conversion error\n");
    } else {
        printf("Converted string: %s\n", buffer);
    }
}

void function_good(wchar_t* input) {
    char buffer[100];
    size_t input_len = wcslen(input);
    if (input_len >= 100) {
        input_len = 99;
    }
    size_t result = wcstombs(buffer, input, input_len + 1);
    if (result == (size_t)-1) {
        printf("Conversion error\n");
    } else {
        printf("Converted string: %s\n", buffer);
    }
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    wchar_t* wide_input = malloc(1000 * sizeof(wchar_t));
    if (wide_input == NULL) {
        return 1;
    }
    
    mbstowcs(wide_input, argv[1], 1000);
    
    function_bad(wide_input);
    function_good(wide_input);
    
    free(wide_input);
    return 0;
}
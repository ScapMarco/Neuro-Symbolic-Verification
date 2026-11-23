#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void function_bad(wchar_t* input) {
    char buffer[10];
    int result = wctomb(buffer, *input);
    if (result > 0) {
        printf("Converted: %s\n", buffer);
    }
}

void function_good(wchar_t* input) {
    char buffer[10];
    int result = wctomb(buffer, *input);
    if (result > 0 && result < sizeof(buffer)) {
        buffer[result] = '\0';
        printf("Converted: %s\n", buffer);
    }
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    
    wchar_t wide_input[2];
    mbstowcs(wide_input, argv[1], 2);
    function_bad(wide_input);
    function_good(wide_input);
    
    return 0;
}
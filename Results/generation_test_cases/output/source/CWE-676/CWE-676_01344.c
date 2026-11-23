#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t* input) {
    char buffer[10];
    int result = wctomb(buffer, *input);
    if (result > 0) {
        printf("Converted %d bytes\n", result);
    }
}

void function_good(wchar_t* input) {
    char buffer[10];
    if (input != NULL) {
        int result = wctomb(buffer, *input);
        if (result > 0 && result < sizeof(buffer)) {
            printf("Converted %d bytes\n", result);
        }
    }
}

int main(int argc, char** argv) {
    if (argc > 1) {
        wchar_t wide_input[2];
        mbstowcs(wide_input, argv[1], 2);
        function_bad(wide_input);
    }
    wchar_t safe_input[2] = {L'A', L'\0'};
    function_good(safe_input);
    return 0;
}
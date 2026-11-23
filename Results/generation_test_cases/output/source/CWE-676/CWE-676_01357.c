#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(wchar_t* input) {
    wchar_t buffer[100];
    int result = swprintf(buffer, L"%s", input);
    return result;
}

int function_good(wchar_t* input) {
    wchar_t buffer[100];
    int result = swprintf(buffer, L"%ls", input);
    return result;
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    wchar_t* input = (wchar_t*)malloc(200 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 200);
    function_bad(input);
    function_good(input);
    free(input);
    return 0;
}
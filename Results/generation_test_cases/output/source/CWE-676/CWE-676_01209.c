#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>

int function_bad(wchar_t* input) {
    wchar_t buffer[100];
    int result = vswprintf(buffer, 100, L"%s", input);
    return result;
}

int function_good(wchar_t* input) {
    wchar_t buffer[100];
    wchar_t* formatted = malloc(200 * sizeof(wchar_t));
    if (formatted == NULL) return -1;
    swprintf(formatted, 200, L"%s", input);
    int result = vswprintf(buffer, 100, L"%s", formatted);
    free(formatted);
    return result;
}

int main(int argc, char** argv) {
    if (argc < 2) return 1;
    wchar_t* input = malloc((strlen(argv[1]) + 1) * sizeof(wchar_t));
    mbstowcs(input, argv[1], strlen(argv[1]) + 1);
    function_bad(input);
    function_good(input);
    free(input);
    return 0;
}
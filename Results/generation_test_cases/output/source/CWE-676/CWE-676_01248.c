#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t *input) {
    char buffer[100];
    size_t result;
    const wchar_t *src = input;
    wchar_t *src_ptr = (wchar_t *)src;
    char *dst = buffer;
    size_t dst_size = sizeof(buffer);
    
    result = wcsnrtombs(dst, &src_ptr, wcslen(src), dst_size, NULL);
    if (result == (size_t)-1) {
        fprintf(stderr, "Conversion error\n");
    } else {
        printf("Converted string: %s\n", buffer);
    }
}

void function_good(wchar_t *input) {
    char buffer[100];
    size_t result;
    const wchar_t *src = input;
    wchar_t *src_ptr = (wchar_t *)src;
    char *dst = buffer;
    size_t dst_size = sizeof(buffer);
    
    if (wcslen(src) > 100) {
        fprintf(stderr, "Input too long\n");
        return;
    }
    
    result = wcsnrtombs(dst, &src_ptr, wcslen(src), dst_size, NULL);
    if (result == (size_t)-1) {
        fprintf(stderr, "Conversion error\n");
    } else {
        printf("Converted string: %s\n", buffer);
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        fprintf(stderr, "Usage: %s <input_string>\n", argv[0]);
        return 1;
    }
    
    wchar_t *wide_input = malloc(1000 * sizeof(wchar_t));
    if (wide_input == NULL) {
        return 1;
    }
    
    mbstowcs(wide_input, argv[1], 1000);
    function_bad(wide_input);
    function_good(wide_input);
    
    free(wide_input);
    return 0;
}
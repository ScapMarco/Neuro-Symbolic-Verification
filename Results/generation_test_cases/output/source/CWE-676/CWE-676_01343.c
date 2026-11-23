#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t* input) {
    char buffer[100];
    size_t result;
    const wchar_t* src = input;
    wchar_t* src_ptr = (wchar_t*)src;
    char* dst = buffer;
    size_t dst_size = sizeof(buffer);
    
    result = wcsnrtombs(dst, &src_ptr, 1000, dst_size, NULL);
    if (result == (size_t)-1) {
        printf("Conversion error\n");
    } else {
        printf("Converted: %s\n", buffer);
    }
}

void function_good(wchar_t* input) {
    char buffer[100];
    size_t result;
    const wchar_t* src = input;
    wchar_t* src_ptr = (wchar_t*)src;
    char* dst = buffer;
    size_t dst_size = sizeof(buffer);
    
    result = wcsnrtombs(dst, &src_ptr, wcslen(input), dst_size, NULL);
    if (result == (size_t)-1) {
        printf("Conversion error\n");
    } else {
        printf("Converted: %s\n", buffer);
    }
}

int main(int argc, char** argv) {
    if (argc != 2) {
        return 1;
    }
    
    wchar_t* input = malloc(1000 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 1000);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
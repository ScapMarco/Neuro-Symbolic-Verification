#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wcsncpy(buffer, input, sizeof(buffer)); // Good: using sizeof on array
    wcsncpy(buffer, input, sizeof(input));  // Bad: using sizeof on pointer, evaluates to 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wcsncpy(buffer, input, sizeof(buffer)); // Good: using sizeof on array
    wcsncpy(buffer, input, 99);             // Good: using correct literal size
}

int main(int argc, char* argv[]) {
    if (argc != 2) {
        return 1;
    }
    
    wchar_t* input = malloc(100 * sizeof(wchar_t));
    mbstowcs(input, argv[1], 100);
    
    function_bad(input);
    function_good(input);
    
    free(input);
    return 0;
}
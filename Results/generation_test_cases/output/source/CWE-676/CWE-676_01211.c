#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t* input) {
    char buffer[100];
    size_t result;
    
    // Vulnerable: using wcsrtombs without checking if input is valid
    // This can lead to buffer overflow or undefined behavior
    result = wcsrtombs(buffer, &input, sizeof(buffer), NULL);
    
    if (result != (size_t)-1) {
        printf("Converted string: %s\n", buffer);
    }
}

void function_good(wchar_t* input) {
    char buffer[100];
    size_t result;
    
    // Safe: checking for null input and ensuring proper bounds
    if (input == NULL) {
        return;
    }
    
    result = wcsrtombs(buffer, &input, sizeof(buffer), NULL);
    
    if (result != (size_t)-1 && result < sizeof(buffer)) {
        printf("Converted string: %s\n", buffer);
    }
}

int main(int argc, char** argv) {
    wchar_t* input = L"Hello World";
    
    if (argc > 1) {
        input = argv[1];
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
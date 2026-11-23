#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    
    // Vulnerable: using memcpy without checking bounds
    memcpy(buffer, input, strlen(input));
    buffer[strlen(input)] = '\0';
    
    // Using potentially dangerous memcmp with untrusted input
    result = memcmp(buffer, "test", 4);
    
    return result;
}

int function_good(char *input) {
    char buffer[100];
    int result;
    
    // Safe: checking bounds before copying
    size_t input_len = strlen(input);
    if (input_len < sizeof(buffer)) {
        memcpy(buffer, input, input_len);
        buffer[input_len] = '\0';
        result = memcmp(buffer, "test", 4);
    } else {
        // Handle error case
        result = -1;
    }
    
    return result;
}

int main(int argc, char *argv[]) {
    char *input;
    
    if (argc > 1) {
        input = argv[1];
    } else {
        input = "test";
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    
    // Vulnerable: using snprintf with a potentially dangerous input
    // that could cause buffer overflows or undefined behavior
    result = snprintf(buffer, 100, "%s", input);
    
    // This could be dangerous if input is not properly validated
    // and contains format specifiers or is extremely long
    return result;
}

int function_good(char *input) {
    char buffer[100];
    int result;
    
    // Safe: using snprintf with proper bounds checking
    // and ensuring input is handled safely
    if (input != NULL) {
        result = snprintf(buffer, sizeof(buffer), "%s", input);
    } else {
        result = snprintf(buffer, sizeof(buffer), "%s", "NULL");
    }
    
    return result;
}

int main(int argc, char *argv[]) {
    char *input = (argc > 1) ? argv[1] : "test";
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
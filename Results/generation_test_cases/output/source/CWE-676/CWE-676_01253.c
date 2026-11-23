#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int function_bad(char *input) {
    char buffer[100];
    int result;
    
    // Vulnerable: using snprintf with a size that may be larger than the buffer
    // This can lead to undefined behavior if input is not properly bounded
    result = snprintf(buffer, 100, "%s", input);
    
    // This is the dangerous usage - the function itself is safe, but the way
    // it's used here could lead to issues if input is maliciously crafted
    // to cause buffer overflows or other issues in downstream processing
    if (result < 0) {
        return -1;
    }
    
    return 0;
}

int function_good(char *input) {
    char buffer[100];
    int result;
    
    // Safe: properly bounded input handling
    if (strlen(input) >= sizeof(buffer)) {
        return -1;
    }
    
    result = snprintf(buffer, sizeof(buffer), "%s", input);
    
    if (result < 0 || result >= sizeof(buffer)) {
        return -1;
    }
    
    return 0;
}

int main(int argc, char *argv[]) {
    char *input = argv[1];
    
    if (input == NULL) {
        input = "test";
    }
    
    function_bad(input);
    function_good(input);
    
    return 0;
}
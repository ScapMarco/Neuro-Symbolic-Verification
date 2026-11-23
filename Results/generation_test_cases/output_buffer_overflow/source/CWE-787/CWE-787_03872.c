#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    char *input = "0123456789";
    ssize_t result;
    
    result = read(0, buffer, 15);  // Writing 15 bytes into 10-byte buffer
    return 0;
}

int function_good() {
    char buffer[10];
    char *input = "0123456789";
    ssize_t result;
    
    result = read(0, buffer, 9);  // Writing 9 bytes into 10-byte buffer
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
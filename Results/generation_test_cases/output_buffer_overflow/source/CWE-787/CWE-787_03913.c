#include <stdio.h>
#include <unistd.h>
#include <string.h>

int function_bad() {
    char buffer[10];
    char *input = "12345678901234567890";  // 20 chars
    ssize_t result = read(0, buffer, 20);  // Writing 20 bytes into 10-byte buffer
    return 0;
}

int function_good() {
    char buffer[10];
    char *input = "12345678901234567890";  // 20 chars
    ssize_t result = read(0, buffer, 9);   // Writing 9 bytes into 10-byte buffer (leaving room for null terminator)
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    char *src = "This is a long string that exceeds the buffer size";
    ssize_t result = read(0, buffer, 15);  // Writing 15 bytes into 10-byte buffer
    return 0;
}

int function_good() {
    char buffer[10];
    char *src = "This is a long string that exceeds the buffer size";
    ssize_t result = read(0, buffer, 9);  // Writing 9 bytes into 10-byte buffer
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
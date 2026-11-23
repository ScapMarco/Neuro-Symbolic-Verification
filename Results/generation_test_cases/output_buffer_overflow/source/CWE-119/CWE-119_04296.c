#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    int bytes_read;
    buffer[9] = '\0';
    bytes_read = read(0, buffer, 11); // Reading 11 bytes into 10-byte buffer
    return bytes_read;
}

int function_good() {
    char buffer[10];
    int bytes_read;
    buffer[9] = '\0';
    bytes_read = read(0, buffer, 10); // Reading 10 bytes into 10-byte buffer
    return bytes_read;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
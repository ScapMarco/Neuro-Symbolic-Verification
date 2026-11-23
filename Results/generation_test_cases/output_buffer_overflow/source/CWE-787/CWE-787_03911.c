#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    char *src = "0123456789";
    int result = read(0, buffer, 15); // Writing 15 bytes into 10-byte buffer
    return result;
}

int function_good() {
    char buffer[10];
    char *src = "0123456789";
    int result = read(0, buffer, 9); // Writing 9 bytes into 10-byte buffer
    return result;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
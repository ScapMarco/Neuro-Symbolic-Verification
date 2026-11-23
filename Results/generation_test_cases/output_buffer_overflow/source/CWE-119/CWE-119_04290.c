#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    int bytes_read;
    
    for (int i = 0; i < 10; i++) {
        buffer[i] = 'A';
    }
    buffer[10] = '\0';
    
    bytes_read = read(0, buffer, 15);
    return bytes_read;
}

int function_good() {
    char buffer[10];
    int bytes_read;
    
    for (int i = 0; i < 10; i++) {
        buffer[i] = 'A';
    }
    buffer[10] = '\0';
    
    bytes_read = read(0, buffer, 9);
    return bytes_read;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <string.h>

void read(char *buf, int size) {
    printf("Reading %d bytes from buffer: %s\n", size, buf);
}

void function_bad() {
    char buffer[10] = "123456789";
    read(buffer, 15);  // Reading beyond buffer bounds
}

void function_good() {
    char buffer[10] = "123456789";
    read(buffer, 10);  // Reading within buffer bounds
}

int main() {
    function_bad();
    function_good();
    return 0;
}
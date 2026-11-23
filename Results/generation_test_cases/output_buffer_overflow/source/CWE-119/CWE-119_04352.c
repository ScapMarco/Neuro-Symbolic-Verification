#include <stdio.h>
#include <string.h>

void read(char *buffer, int size) {
    printf("Reading %d bytes from buffer\n", size);
    for (int i = 0; i < size; i++) {
        if (buffer[i] == '\0') break;
        printf("%c", buffer[i]);
    }
    printf("\n");
}

void function_bad() {
    char buffer[10] = "hello";
    read(buffer, 15); // Reading beyond buffer bounds
}

void function_good() {
    char buffer[10] = "hello";
    read(buffer, 10); // Reading within buffer bounds
}

int main() {
    function_bad();
    function_good();
    return 0;
}
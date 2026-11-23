#include <stdio.h>

void function_bad() {
    char buffer[50];
    char large_data[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%s", buffer);
    buffer[0] = 'X';
}

void function_good() {
    char buffer[50];
    char large_data[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%49s", buffer);
    buffer[0] = 'X';
}

int main() {
    function_bad();
    function_good();
    return 0;
}
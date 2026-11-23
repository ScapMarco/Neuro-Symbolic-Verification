#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%s", buffer);
    // Vulnerability: source is larger than destination buffer
    // No size check before copy
    int i = 0;
    while (source[i] != '\0') {
        buffer[i] = source[i];
        i++;
    }
    buffer[i] = '\0';
}

void function_good() {
    char buffer[50];
    char source[50] = "This is a string that fits exactly in the buffer";
    scanf("%49s", buffer);
    // Safe: source is no larger than destination buffer
    int i = 0;
    while (source[i] != '\0') {
        buffer[i] = source[i];
        i++;
    }
    buffer[i] = '\0';
}

int main() {
    function_bad();
    function_good();
    return 0;
}
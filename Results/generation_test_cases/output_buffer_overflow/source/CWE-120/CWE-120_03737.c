#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%s", buffer);
    // Vulnerable: no size check, source is larger than destination
    // This is a simplified example, in practice the source would be read from stdin
    // but we're simulating it with a fixed large string
    int i = 0;
    while (source[i] != '\0' && i < 50) {
        buffer[i] = source[i];
        i++;
    }
    buffer[i] = '\0';
}

void function_good() {
    char buffer[50];
    char source[100] = "This is a short string that fits within the buffer";
    scanf("%49s", buffer); // Safe: field width prevents buffer overflow
    int i = 0;
    while (source[i] != '\0' && i < 49) {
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
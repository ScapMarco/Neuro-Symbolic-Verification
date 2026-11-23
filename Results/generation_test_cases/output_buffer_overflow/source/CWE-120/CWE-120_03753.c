#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size and will cause a buffer overflow when copied.";
    scanf("%s", buffer);
    // Vulnerable: no size check, source is larger than destination
    int i = 0;
    while (source[i] != '\0') {
        buffer[i] = source[i];
        i++;
    }
    buffer[i] = '\0';
}

void function_good() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size and will cause a buffer overflow when copied.";
    scanf("%49s", buffer);
    // Safe: source is larger than destination but scanf width limits input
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
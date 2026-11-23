#include <stdio.h>

void function_bad() {
    char buffer[50];
    char large_data[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator.";
    scanf("%s", buffer);
    // Vulnerability: buffer overflow occurs because large_data is larger than buffer
    // and no size checking is performed before copying
    int i = 0;
    while (large_data[i] != '\0' && i < 50) {
        buffer[i] = large_data[i];
        i++;
    }
    buffer[i] = '\0';
}

void function_good() {
    char buffer[50];
    char small_data[49] = "This is a short string that fits in the buffer.";
    scanf("%49s", buffer);
    // Safe: the width specifier %49s limits input to 49 characters plus null terminator
    int i = 0;
    while (small_data[i] != '\0' && i < 50) {
        buffer[i] = small_data[i];
        i++;
    }
    buffer[i] = '\0';
}

int main() {
    function_bad();
    function_good();
    return 0;
}
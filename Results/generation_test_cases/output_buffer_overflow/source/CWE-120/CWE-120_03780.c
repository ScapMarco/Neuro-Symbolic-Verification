#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size and will cause a buffer overflow when copied.";
    scanf("%s", buffer);
    // Vulnerable: no size check, source is larger than destination
    // This is a simplified example for demonstration purposes only
}

void function_good() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size and will cause a buffer overflow when copied.";
    scanf("%49s", buffer);
    // Safe: field width limits input to prevent buffer overflow
}

int main() {
    function_bad();
    function_good();
    return 0;
}
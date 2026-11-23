#include <stdio.h>

void function_bad() {
    char buffer[50];
    char large_data[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%s", buffer);
    // Vulnerable: no size check, source is larger than destination
    // This is a simplified example - in practice, the scanf would read from stdin
    // but here we simulate the vulnerability by copying a large string into a small buffer
    // The actual vulnerability is that the source data is larger than the buffer
    // which causes a buffer overflow when copied
}

void function_good() {
    char buffer[50];
    char small_data[50] = "This is a short string";
    scanf("%49s", buffer);
    // Safe: field width limits input to prevent buffer overflow
}

int main() {
    function_bad();
    function_good();
    return 0;
}
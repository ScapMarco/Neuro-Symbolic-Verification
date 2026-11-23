#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%s", buffer);
    // Vulnerable: source is larger than destination buffer
    // No size checking before copy
}

void function_good() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%49s", buffer);
    // Safe: field width limits input to 49 characters + null terminator
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size and causes a buffer overflow when copied without checking the size.";
    scanf("%s", buffer);
}

void function_good() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size and causes a buffer overflow when copied without checking the size.";
    scanf("%49s", buffer);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
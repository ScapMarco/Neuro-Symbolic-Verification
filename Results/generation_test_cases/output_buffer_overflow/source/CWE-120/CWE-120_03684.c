#include <stdio.h>

void function_bad() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size limit and will cause a buffer overflow when copied.";
    scanf("%s", buffer);
}

void function_good() {
    char buffer[50];
    char source[100] = "This is a very long string that exceeds the buffer size limit and will cause a buffer overflow when copied.";
    scanf("%49s", buffer);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
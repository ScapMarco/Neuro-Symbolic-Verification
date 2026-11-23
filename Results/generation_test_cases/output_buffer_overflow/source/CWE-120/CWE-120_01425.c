#include <stdio.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%s", dest);
    dest[49] = '\0';
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the buffer size of fifty characters including the null terminator";
    scanf("%49s", dest);
    dest[49] = '\0';
}

int main() {
    function_bad();
    function_good();
    return 0;
}
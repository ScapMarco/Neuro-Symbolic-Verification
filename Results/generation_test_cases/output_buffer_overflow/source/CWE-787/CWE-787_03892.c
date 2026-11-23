#include <string.h>
#include <stdio.h>

void function_bad() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 10);  // Buffer overflow: 10 > sizeof(buffer) - strlen(buffer) - 1
}

void function_good() {
    char buffer[10] = "hello";
    char src[] = " world!";
    strncat(buffer, src, 4);   // Safe: 4 <= sizeof(buffer) - strlen(buffer) - 1
}

int main() {
    function_bad();
    function_good();
    return 0;
}
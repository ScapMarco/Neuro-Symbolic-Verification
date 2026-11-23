#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10] = "hello";
    char source[] = " world!";
    strncat(buffer, source, 7);  // Buffer overflow: 5 + 6 = 11 > 10
}

void function_good() {
    char buffer[10] = "hello";
    char source[] = " world!";
    strncat(buffer, source, 5);  // Safe: 5 + 5 = 10 <= 10
}

int main() {
    function_bad();
    function_good();
    return 0;
}
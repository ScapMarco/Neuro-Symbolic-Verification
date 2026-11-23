#include <string.h>
#include <stdio.h>

void function_bad() {
    char src[10] = "HelloWorld";
    char dest[5];
    strncpy(dest, src, 10); // Buffer overflow: dest is only 5 bytes but we copy 10 bytes
}

void function_good() {
    char src[10] = "HelloWorld";
    char dest[11]; // Extra space for null terminator
    strncpy(dest, src, 10); // Safe: dest has enough space for 10 chars + null terminator
}

int main() {
    function_bad();
    function_good();
    return 0;
}
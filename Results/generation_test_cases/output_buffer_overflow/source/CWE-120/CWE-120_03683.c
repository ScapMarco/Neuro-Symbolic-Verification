#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50] = "Initial";
    char src[60] = "This is a very long string that exceeds the destination buffer size";
    strncat(dest, src, 59);  // Buffer overflow: src is larger than dest can hold
}

void function_good() {
    char dest[50] = "Initial";
    char src[60] = "This is a very long string that exceeds the destination buffer size";
    strncat(dest, src, 44);  // Safe: src fits within dest including terminator
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[50] = "Initial content: ";
    char src[60] = "This is a very long string that exceeds the destination buffer size when concatenated";
    strncat(dest, src, 60);
}

void function_good() {
    char dest[50] = "Initial content: ";
    char src[60] = "This is a very long string that exceeds the destination buffer size when concatenated";
    strncat(dest, src, 49 - strlen(dest));
}

int main() {
    function_bad();
    function_good();
    return 0;
}
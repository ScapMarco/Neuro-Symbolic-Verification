#include <stdio.h>
#include <string.h>

void sink_strncpy(char *dest, const char *src, size_t n) {
    strncpy(dest, src, n);
    dest[n-1] = '\0';
}

void function_bad() {
    char buffer[10];
    char *source = "This is a long string";
    strncpy(buffer, source, 15);  // Writing beyond buffer bounds
    sink_strncpy(buffer, source, 15);
}

void function_good() {
    char buffer[10];
    char *source = "This is a long string";
    strncpy(buffer, source, 9);   // Writing within buffer bounds
    sink_strncpy(buffer, source, 9);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
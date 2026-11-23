#include <stdio.h>
#include <string.h>

void sink_function(const char* str) {
    printf("String: %s\n", str);
}

void function_bad() {
    char buffer[10];
    char source[] = "This is a long string";
    strncpy(buffer, source, 15); // Writing beyond buffer bounds
    buffer[10] = '\0'; // Ensure null termination
    sink_function(buffer);
}

void function_good() {
    char buffer[10];
    char source[] = "This is a long string";
    strncpy(buffer, source, 9); // Writing within buffer bounds
    buffer[9] = '\0'; // Ensure null termination
    sink_function(buffer);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
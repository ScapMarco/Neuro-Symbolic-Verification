#include <string.h>
#include <stdio.h>

void sink_function(const char* str) {
    printf("String: %s\n", str);
}

void function_bad() {
    char buffer[10];
    char source[] = "This is a long string for testing";
    strncpy(buffer, source, 15); // Writing beyond buffer bounds
    buffer[10] = '\0'; // Manual termination to avoid undefined behavior
    sink_function(buffer);
}

void function_good() {
    char buffer[10];
    char source[] = "This is a long string for testing";
    strncpy(buffer, source, 9); // Writing within buffer bounds
    buffer[9] = '\0'; // Manual termination
    sink_function(buffer);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
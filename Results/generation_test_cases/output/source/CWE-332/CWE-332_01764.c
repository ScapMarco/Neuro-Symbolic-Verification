#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int rand();

void sink_function(int value) {
    printf("Random value: %d\n", value);
}

void function_bad() {
    int session_id = rand();
    sink_function(session_id);
}

void function_good() {
    srand(42); // Using a fixed seed for demonstration, but in practice should use high entropy
    int session_id = rand();
    sink_function(session_id);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

int rand();

void sink_rand(int value) {
    printf("Random value: %d\n", value);
}

void function_bad() {
    int session_id = rand();
    sink_rand(session_id);
}

void function_good() {
    srand(42); // Using a fixed seed for demonstration - in practice use time() or /dev/urandom
    int session_id = rand();
    sink_rand(session_id);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void rand_sink(int value) {
    printf("Random value: %d\n", value);
}

void function_bad() {
    int session_id = rand();
    rand_sink(session_id);
}

void function_good() {
    srand(12345); // Using a fixed seed for demonstration - in practice use time() or /dev/urandom
    int session_id = rand();
    rand_sink(session_id);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
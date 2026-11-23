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
    srand((unsigned int)time(NULL));
    int session_id = rand();
    sink_function(session_id);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
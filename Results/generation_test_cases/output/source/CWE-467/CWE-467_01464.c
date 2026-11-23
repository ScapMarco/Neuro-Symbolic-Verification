#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void* memcpy(void *dest, const void *src, size_t n);

void sink_memcpy(char* buffer, char* input) {
    memcpy(buffer, input, sizeof(input));
}

void function_bad() {
    char* input = "hello world";
    char buffer[20];
    sink_memcpy(buffer, input);
}

void function_good() {
    char* input = "hello world";
    char buffer[20];
    memcpy(buffer, input, sizeof(buffer));
}

int main(int argc, char** argv) {
    if (argc > 1) {
        char buffer[20];
        sink_memcpy(buffer, argv[1]);
    }
    function_bad();
    function_good();
    return 0;
}
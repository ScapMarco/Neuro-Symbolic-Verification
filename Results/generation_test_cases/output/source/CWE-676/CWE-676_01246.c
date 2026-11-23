#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void sink_function(char *buffer) {
    char *heap_buffer = malloc(100);
    if (heap_buffer != NULL) {
        strcpy(heap_buffer, buffer);
        printf("Copied: %s\n", heap_buffer);
        free(heap_buffer);
    }
}

void function_bad(int size) {
    char *stack_buffer = (char*)alloca(size);
    if (stack_buffer != NULL) {
        memset(stack_buffer, 'A', size);
        stack_buffer[size-1] = '\0';
        sink_function(stack_buffer);
    }
}

void function_good(int size) {
    char *stack_buffer = (char*)alloca(size);
    if (stack_buffer != NULL) {
        memset(stack_buffer, 'A', size-1);
        stack_buffer[size-1] = '\0';
        sink_function(stack_buffer);
    }
}

int main(int argc, char *argv[]) {
    if (argc != 2) {
        return 1;
    }
    
    int input_size = atoi(argv[1]);
    function_bad(input_size);
    function_good(50);
    
    return 0;
}
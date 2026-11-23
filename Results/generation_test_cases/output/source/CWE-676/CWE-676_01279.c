#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void function_bad(FILE *input_file) {
    char buffer[10];
    int value;
    
    if (input_file != NULL) {
        fscanf(input_file, "%s", buffer);
        fscanf(input_file, "%d", &value);
        
        if (value > 0) {
            char *dynamic_buffer = (char *)malloc(value * sizeof(char));
            if (dynamic_buffer != NULL) {
                fscanf(input_file, "%s", dynamic_buffer);
                free(dynamic_buffer);
            }
        }
    }
}

void function_good(FILE *input_file) {
    char buffer[10];
    int value;
    
    if (input_file != NULL) {
        fscanf(input_file, "%9s", buffer);
        fscanf(input_file, "%d", &value);
        
        if (value > 0 && value < 1000) {
            char *dynamic_buffer = (char *)malloc(value * sizeof(char));
            if (dynamic_buffer != NULL) {
                fscanf(input_file, "%s", dynamic_buffer);
                free(dynamic_buffer);
            }
        }
    }
}

int main(int argc, char *argv[]) {
    FILE *input_file;
    
    if (argc > 1) {
        input_file = fopen(argv[1], "r");
        if (input_file != NULL) {
            function_bad(input_file);
            fclose(input_file);
        }
    }
    
    input_file = fopen("/dev/null", "r");
    if (input_file != NULL) {
        function_good(input_file);
        fclose(input_file);
    }
    
    return 0;
}
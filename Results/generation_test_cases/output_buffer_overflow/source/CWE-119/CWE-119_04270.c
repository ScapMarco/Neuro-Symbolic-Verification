#include <stdio.h>
#include <string.h>

void function_bad() {
    char buffer[10];
    char *result = fgets(buffer, 15, stdin);  // Buffer overflow: 15 > 10
}

void function_good() {
    char buffer[10];
    char *result = fgets(buffer, 10, stdin);  // Correct: 10 == 10
}

int main() {
    function_bad();
    function_good();
    return 0;
}
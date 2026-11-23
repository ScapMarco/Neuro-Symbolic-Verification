#include <stdio.h>

void function_bad() {
    char buffer[10];
    fgets(buffer, 15, stdin);
}

void function_good() {
    char buffer[10];
    fgets(buffer, 10, stdin);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
#include <stdio.h>

void function_bad() {
    char buffer[5];
    scanf("%s", buffer);
}

void function_good() {
    char buffer[6];
    scanf("%s", buffer);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
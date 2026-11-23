#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[20];
    char src[10] = "hello";
    strcat(dest, src); 
}

void function_good() {
    char dest[20] = "";
    char src[10] = "hello";
    strcat(dest, src); 
}

int main() {
    function_bad();
    function_good();
    return 0;
}
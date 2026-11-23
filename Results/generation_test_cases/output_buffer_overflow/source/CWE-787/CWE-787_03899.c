#include <string.h>
#include <stdio.h>

void function_bad() {
    char dest[10];
    char src[] = "This is a long string for testing";
    strncpy(dest, src, 15); 
    printf("Bad function completed\n");
}

void function_good() {
    char dest[10];
    char src[] = "This is a long string for testing";
    strncpy(dest, src, 9);  
    printf("Good function completed\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
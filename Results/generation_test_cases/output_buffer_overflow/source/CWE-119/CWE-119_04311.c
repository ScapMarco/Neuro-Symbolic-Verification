#include <string.h>
#include <stdio.h>

void function_bad() {
    char src[] = "This is a test string";
    char dest[10];
    strncpy(dest, src, 20);  // Writing beyond the bounds of dest
    printf("Result: %s\n", dest);
}

void function_good() {
    char src[] = "This is a test string";
    char dest[10];
    strncpy(dest, src, 9);   // Writing exactly within the bounds of dest
    dest[9] = '\0';          // Ensure null termination
    printf("Result: %s\n", dest);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
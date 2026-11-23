#include <stdio.h>
#include <unistd.h>
#include <string.h>

int function_bad() {
    char buffer[10];
    char *src = "This is a long string";
    ssize_t result;
    
    result = read(0, buffer, 15); /* Vulnerability: 15 > 10 */
    
    return 0;
}

int function_good() {
    char buffer[10];
    char *src = "This is a long string";
    ssize_t result;
    
    result = read(0, buffer, 9); /* Safe: 9 < 10 */
    
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
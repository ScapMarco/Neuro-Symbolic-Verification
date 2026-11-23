#include <stdio.h>
#include <unistd.h>
#include <string.h>

int function_bad() {
    char buffer[10];
    char *src = "01234567890123456789";
    int result = read(0, buffer, 15);
    return result;
}

int function_good() {
    char buffer[10];
    char *src = "01234567890123456789";
    int result = read(0, buffer, 9);
    return result;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
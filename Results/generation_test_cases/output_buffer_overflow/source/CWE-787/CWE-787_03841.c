#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    char *input = "01234567890123456789";
    ssize_t result = read(0, buffer, 15);
    return 0;
}

int function_good() {
    char buffer[10];
    char *input = "01234567890123456789";
    ssize_t result = read(0, buffer, 9);
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
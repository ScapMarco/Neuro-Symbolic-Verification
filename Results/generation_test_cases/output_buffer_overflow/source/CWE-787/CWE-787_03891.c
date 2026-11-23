#include <stdio.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    char *src = "0123456789";
    int fd = 0;
    ssize_t result = read(fd, buffer, 15); 
    return 0;
}

int function_good() {
    char buffer[10];
    char *src = "0123456789";
    int fd = 0;
    ssize_t result = read(fd, buffer, 9); 
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
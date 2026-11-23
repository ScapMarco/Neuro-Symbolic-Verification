#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    int socket_fd = 0;
    int size = 15; // Larger than buffer capacity
    recv(socket_fd, buffer, size, 0);
    return 0;
}

int function_good() {
    char buffer[10];
    int socket_fd = 0;
    int size = 9; // Fits in buffer including terminator
    recv(socket_fd, buffer, size, 0);
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
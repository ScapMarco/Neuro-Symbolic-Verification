#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

void function_bad() {
    char buffer[10];
    int socket_fd = 0;
    size_t size = 15; // Too large, will cause buffer overflow
    recv(socket_fd, buffer, size, 0);
}

void function_good() {
    char buffer[10];
    int socket_fd = 0;
    size_t size = 9; // Correct size, fits within buffer including terminator
    recv(socket_fd, buffer, size, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
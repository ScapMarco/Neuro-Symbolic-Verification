#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

int recv_function(int sockfd, void *buf, size_t len, int flags) {
    return recv(sockfd, buf, len, flags);
}

void function_bad() {
    char buffer[10];
    int socket_fd = 0;
    size_t size = 15; // This will cause out of bounds read/write
    recv_function(socket_fd, buffer, size, 0);
}

void function_good() {
    char buffer[10];
    int socket_fd = 0;
    size_t size = 10; // This keeps the operation within bounds
    recv_function(socket_fd, buffer, size, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
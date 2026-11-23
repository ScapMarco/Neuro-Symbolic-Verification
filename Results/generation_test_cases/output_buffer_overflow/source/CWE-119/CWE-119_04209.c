#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

void function_bad() {
    char buffer[10];
    int socket_fd = 0;
    size_t bad_size = 15;  // This will cause out-of-bounds read/write
    
    recv(socket_fd, buffer, bad_size, 0);
}

void function_good() {
    char buffer[10];
    int socket_fd = 0;
    size_t good_size = 10;  // This fits exactly with the buffer size
    
    recv(socket_fd, buffer, good_size, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
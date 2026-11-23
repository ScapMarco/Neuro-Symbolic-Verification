#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int recv(int sockfd, void *buf, size_t len, int flags) {
    // Simulated recv function
    char *test_data = "Hello World";
    size_t data_len = strlen(test_data);
    if (len > data_len) len = data_len;
    memcpy(buf, test_data, len);
    return len;
}

void function_bad() {
    char buffer[10];
    int socket_fd = 0;
    // Buffer overflow: reading 15 bytes into 10-byte buffer
    recv(socket_fd, buffer, 15, 0);
}

void function_good() {
    char buffer[10];
    int socket_fd = 0;
    // Safe: reading 9 bytes into 10-byte buffer (leaving room for null terminator)
    recv(socket_fd, buffer, 9, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
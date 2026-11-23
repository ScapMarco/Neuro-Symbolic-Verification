#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int recv(int sockfd, void *buf, size_t len, int flags) {
    // Simulate recv behavior
    if (len > 0) {
        memset(buf, 'A', len - 1);
        *((char*)buf + len - 1) = '\0';
        return len;
    }
    return 0;
}

void function_bad() {
    char buffer[10];
    int sock = 0;
    // Buffer size is 10, but we pass 15 as the size argument
    recv(sock, buffer, 15, 0);
}

void function_good() {
    char buffer[10];
    int sock = 0;
    // Buffer size is 10, we pass 9 as the size argument to leave space for null terminator
    recv(sock, buffer, 9, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
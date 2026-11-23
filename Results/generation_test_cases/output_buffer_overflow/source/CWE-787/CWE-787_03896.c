#include <stdio.h>
#include <string.h>
#include <sys/socket.h>
#include <unistd.h>

int function_bad() {
    char buffer[10];
    int sock = socket(AF_INET, SOCK_STREAM, 0);
    if (sock < 0) return -1;
    
    // Vulnerable call: size argument is larger than buffer capacity
    // Buffer size is 10, but we're requesting 15 bytes
    recv(sock, buffer, 15, 0);
    close(sock);
    return 0;
}

int function_good() {
    char buffer[10];
    int sock = socket(AF_INET, SOCK_STREAM, 0);
    if (sock < 0) return -1;
    
    // Safe call: size argument fits within buffer capacity
    // Buffer size is 10, we're requesting 9 bytes (leaving space for null terminator)
    recv(sock, buffer, 9, 0);
    close(sock);
    return 0;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
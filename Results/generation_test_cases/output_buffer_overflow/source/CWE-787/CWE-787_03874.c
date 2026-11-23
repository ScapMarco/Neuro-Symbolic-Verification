#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int recv(int sockfd, void *buf, size_t n, int flags) {
    // Simulate recv behavior
    char *test_data = "Hello World";
    size_t len = strlen(test_data);
    if (len > n) len = n;
    memcpy(buf, test_data, len);
    return len;
}

void function_bad() {
    char buffer[10];
    // Vulnerable call: size argument is larger than buffer capacity
    recv(0, buffer, 15, 0);
}

void function_good() {
    char buffer[10];
    // Safe call: size argument fits within buffer capacity
    recv(0, buffer, 9, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
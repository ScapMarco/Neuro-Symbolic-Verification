#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int recv(int sockfd, void *buf, size_t len, int flags) {
    // Simulate recv behavior
    char *test_data = "Hello World";
    size_t copy_len = (len < strlen(test_data)) ? len : strlen(test_data);
    memcpy(buf, test_data, copy_len);
    return copy_len;
}

void function_bad() {
    char buffer[10];
    // Buffer size is 10, but we pass 15 as the size argument to recv
    // This causes an out-of-bounds write when recv tries to write 15 bytes
    // into a 10-byte buffer
    recv(0, buffer, 15, 0);
}

void function_good() {
    char buffer[10];
    // Buffer size is 10, and we pass 9 as the size argument to recv
    // This is safe because 9 <= 10
    recv(0, buffer, 9, 0);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
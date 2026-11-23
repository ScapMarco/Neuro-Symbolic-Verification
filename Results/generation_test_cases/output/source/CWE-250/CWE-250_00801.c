#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <string.h>

void mock_seteuid(uid_t uid) {
    // Mock implementation for testing
    if (uid == 0) {
        printf("Setting effective UID to root\n");
    } else {
        printf("Setting effective UID to %d\n", uid);
    }
}

void function_bad(char* input) {
    uid_t root_uid = 0;
    uid_t normal_uid = 1000;
    
    mock_seteuid(root_uid);
    printf("Privileged operation performed\n");
    
    // Simulate some operation that doesn't require root privileges
    char buffer[256];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    printf("Processing input: %s\n", buffer);
    
    // Vulnerability: privileges not dropped after use
    // mock_seteuid(normal_uid); // This line is missing, causing unnecessary privileges
}

void function_good(char* input) {
    uid_t root_uid = 0;
    uid_t normal_uid = 1000;
    
    mock_seteuid(root_uid);
    printf("Privileged operation performed\n");
    
    // Simulate some operation that doesn't require root privileges
    char buffer[256];
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    printf("Processing input: %s\n", buffer);
    
    // Safe: privileges dropped after use
    mock_seteuid(normal_uid);
    printf("Privileges dropped\n");
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        printf("Usage: %s <input_string>\n", argv[0]);
        return 1;
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
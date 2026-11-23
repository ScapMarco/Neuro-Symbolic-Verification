#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <netdb.h>
#include <unistd.h>

void function_bad(char *input) {
    struct hostent *host_entry;
    char buffer[128];
    
    strcpy(buffer, input);
    host_entry = gethostbyname(buffer);
    
    if (host_entry == NULL) {
        printf("Host lookup failed\n");
    } else {
        printf("Host found: %s\n", host_entry->h_name);
    }
}

void function_good(char *input) {
    struct hostent *host_entry;
    char buffer[128];
    
    if (strlen(input) >= sizeof(buffer)) {
        printf("Input too long\n");
        return;
    }
    
    strcpy(buffer, input);
    host_entry = gethostbyname(buffer);
    
    if (host_entry == NULL) {
        printf("Host lookup failed\n");
    } else {
        printf("Host found: %s\n", host_entry->h_name);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("example.com");
    
    return 0;
}
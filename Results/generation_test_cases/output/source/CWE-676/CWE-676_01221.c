#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <netdb.h>
#include <unistd.h>

void function_bad(char *input) {
    struct hostent *hp;
    char buffer[128];
    
    strcpy(buffer, input);
    hp = gethostbyname(buffer);
    if (hp == NULL) {
        printf("Host not found\n");
    } else {
        printf("Host found: %s\n", hp->h_name);
    }
}

void function_good(char *input) {
    struct hostent *hp;
    char buffer[128];
    
    strncpy(buffer, input, sizeof(buffer) - 1);
    buffer[sizeof(buffer) - 1] = '\0';
    hp = gethostbyname(buffer);
    if (hp == NULL) {
        printf("Host not found\n");
    } else {
        printf("Host found: %s\n", hp->h_name);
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
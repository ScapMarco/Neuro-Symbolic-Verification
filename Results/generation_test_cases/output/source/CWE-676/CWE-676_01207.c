#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <sys/socket.h>
#include <netdb.h>
#include <arpa/inet.h>

void function_bad(char *input) {
    struct hostent *hp;
    unsigned char addr[4];
    int i;
    
    for (i = 0; i < 4; i++) {
        addr[i] = (unsigned char)atoi(strtok(input, "."));
        input = strchr(input, '.') + 1;
    }
    
    hp = gethostbyaddr((char *)&addr, sizeof(addr), AF_INET);
    if (hp != NULL) {
        printf("Host name: %s\n", hp->h_name);
    }
}

void function_good(char *input) {
    struct hostent *hp;
    unsigned char addr[4];
    int i;
    
    for (i = 0; i < 4; i++) {
        addr[i] = (unsigned char)atoi(strtok(input, "."));
        input = strchr(input, '.') + 1;
    }
    
    hp = gethostbyaddr((char *)&addr, sizeof(addr), AF_INET);
    if (hp != NULL) {
        printf("Host name: %s\n", hp->h_name);
    }
}

int main(int argc, char *argv[]) {
    char *input;
    
    if (argc < 2) {
        input = "127.0.0.1";
    } else {
        input = argv[1];
    }
    
    function_bad(input);
    function_good("127.0.0.1");
    
    return 0;
}
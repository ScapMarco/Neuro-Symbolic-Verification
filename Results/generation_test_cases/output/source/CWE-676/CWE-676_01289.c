#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <netdb.h>
#include <unistd.h>

void function_bad(char *input) {
    struct hostent *hp;
    char *addr = "127.0.0.1";
    int len = strlen(addr);
    hp = gethostbyaddr(addr, len, AF_INET);
    if (hp != NULL) {
        printf("Host name: %s\n", hp->h_name);
    }
}

void function_good(char *input) {
    struct hostent *hp;
    char addr[4] = {127, 0, 0, 1};
    hp = gethostbyaddr(addr, 4, AF_INET);
    if (hp != NULL) {
        printf("Host name: %s\n", hp->h_name);
    }
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("test");
    return 0;
}
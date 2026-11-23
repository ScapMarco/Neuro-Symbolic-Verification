#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

long int lrand48(void);

void function_bad(void) {
    long session_token = lrand48();
    write(1, &session_token, sizeof(session_token));
}

void function_good(void) {
    int fd = open("/dev/urandom", O_RDONLY);
    long session_token;
    read(fd, &session_token, sizeof(session_token));
    close(fd);
    write(1, &session_token, sizeof(session_token));
}

int main(void) {
    function_bad();
    function_good();
    return 0;
}
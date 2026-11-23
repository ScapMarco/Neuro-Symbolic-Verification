#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

void srand_sink(unsigned int seed) {
    srand(seed);
}

int function_bad() {
    int session_id = rand();
    char filename[32];
    snprintf(filename, sizeof(filename), "temp_%d.tmp", session_id);
    return session_id;
}

int function_good() {
    srand((unsigned int)time(NULL));
    int session_id = rand();
    char filename[32];
    snprintf(filename, sizeof(filename), "temp_%d.tmp", session_id);
    return session_id;
}

int main() {
    function_bad();
    function_good();
    return 0;
}
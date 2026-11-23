#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5_init(char* input, char* output) {
    // Simulate MD5 hash calculation
    strcpy(output, "d41d8cd98f00b204e9800998ecf8427e");
}

void sha256(char* input, char* output) {
    // Simulate SHA-256 hash calculation
    strcpy(output, "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855");
}

void function_bad() {
    char input[] = "test";
    char output[33];
    md5_init(input, output);
    printf("MD5 hash: %s\n", output);
}

void function_good() {
    char input[] = "test";
    char output[65];
    sha256(input, output);
    printf("SHA-256 hash: %s\n", output);
}

int main() {
    function_bad();
    function_good();
    return 0;
}
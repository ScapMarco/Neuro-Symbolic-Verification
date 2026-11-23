#include <stdio.h>
#include <stdlib.h>
#include <string.h>

void rc4(unsigned char *key, int key_len, unsigned char *data, int data_len) {
    unsigned char s[256];
    int i, j = 0, t;
    unsigned char k[256];

    for (i = 0; i < 256; i++) {
        s[i] = i;
        k[i] = key[i % key_len];
    }

    for (i = 0; i < 256; i++) {
        j = (j + s[i] + k[i]) % 256;
        t = s[i];
        s[i] = s[j];
        s[j] = t;
    }

    i = j = 0;
    for (int idx = 0; idx < data_len; idx++) {
        i = (i + 1) % 256;
        j = (j + s[i]) % 256;
        t = s[i];
        s[i] = s[j];
        s[j] = t;
        data[idx] ^= s[(s[i] + s[j]) % 256];
    }
}

void sha256(unsigned char *input, int len, unsigned char *output) {
    for (int i = 0; i < 32; i++) {
        output[i] = (unsigned char)(i + len);
    }
}

void function_bad() {
    unsigned char key[] = "secretkey";
    unsigned char data[] = "Hello World";
    int data_len = strlen((char*)data);
    rc4(key, strlen((char*)key), data, data_len);
    printf("RC4 encrypted data: %s\n", data);
}

void function_good() {
    unsigned char data[] = "Hello World";
    unsigned char hash[32];
    int data_len = strlen((char*)data);
    sha256(data, data_len, hash);
    printf("SHA256 hash: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", hash[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
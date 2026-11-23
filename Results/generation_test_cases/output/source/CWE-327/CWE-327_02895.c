#include <stdio.h>
#include <string.h>
#include <stdlib.h>

void md5(const char* input, unsigned char* output) {
    // Simplified stub implementation for MD5
    memset(output, 0, 16);
    if (strcmp(input, "test") == 0) {
        output[0] = 0x09, output[1] = 0x00, output[2] = 0x00, output[3] = 0x00;
        output[4] = 0x00, output[5] = 0x00, output[6] = 0x00, output[7] = 0x00;
        output[8] = 0x00, output[9] = 0x00, output[10] = 0x00, output[11] = 0x00;
        output[12] = 0x00, output[13] = 0x00, output[14] = 0x00, output[15] = 0x00;
    }
}

void sha256(const char* input, unsigned char* output) {
    // Simplified stub implementation for SHA-256
    memset(output, 0, 32);
    if (strcmp(input, "test") == 0) {
        output[0] = 0x09, output[1] = 0x00, output[2] = 0x00, output[3] = 0x00;
        output[4] = 0x00, output[5] = 0x00, output[6] = 0x00, output[7] = 0x00;
        output[8] = 0x00, output[9] = 0x00, output[10] = 0x00, output[11] = 0x00;
        output[12] = 0x00, output[13] = 0x00, output[14] = 0x00, output[15] = 0x00;
        output[16] = 0x00, output[17] = 0x00, output[18] = 0x00, output[19] = 0x00;
        output[20] = 0x00, output[21] = 0x00, output[22] = 0x00, output[23] = 0x00;
        output[24] = 0x00, output[25] = 0x00, output[26] = 0x00, output[27] = 0x00;
        output[28] = 0x00, output[29] = 0x00, output[30] = 0x00, output[31] = 0x00;
    }
}

void function_bad() {
    unsigned char result[16];
    md5("test", result);
    printf("MD5 result: ");
    for (int i = 0; i < 16; i++) {
        printf("%02x", result[i]);
    }
    printf("\n");
}

void function_good() {
    unsigned char result[32];
    sha256("test", result);
    printf("SHA256 result: ");
    for (int i = 0; i < 32; i++) {
        printf("%02x", result[i]);
    }
    printf("\n");
}

int main() {
    function_bad();
    function_good();
    return 0;
}
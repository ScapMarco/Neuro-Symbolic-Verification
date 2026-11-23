#include <stdio.h>

void function_bad() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size by far and will cause a buffer overflow when copied.";
    scanf("%s", dest);
    dest[0] = '\0';
    int i;
    for (i = 0; i < 100; i++) {
        if (src[i] == '\0') break;
        dest[i] = src[i];
    }
    dest[i] = '\0';
}

void function_good() {
    char dest[50];
    char src[100] = "This is a very long string that exceeds the destination buffer size by far and will cause a buffer overflow when copied.";
    scanf("%49s", dest);
    dest[0] = '\0';
    int i;
    for (i = 0; i < 49 && src[i] != '\0'; i++) {
        dest[i] = src[i];
    }
    dest[i] = '\0';
}

int main() {
    function_bad();
    function_good();
    return 0;
}
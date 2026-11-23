#include <stdio.h>

void function_bad() {
    char buffer[50];
    char large_data[100] = "This is a very long string that exceeds the buffer size and will cause a buffer overflow when copied.";
    scanf("%s", buffer);
    // Vulnerable: no size check, large_data is larger than buffer
    for (int i = 0; i < 100; i++) {
        buffer[i] = large_data[i];
    }
}

void function_good() {
    char buffer[50];
    char small_data[49] = "This is a short string that fits in the buffer.";
    scanf("%49s", buffer);
    // Safe: size is checked and small_data fits in buffer
    for (int i = 0; i < 49; i++) {
        buffer[i] = small_data[i];
    }
}

int main() {
    function_bad();
    function_good();
    return 0;
}
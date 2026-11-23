#include <stdio.h>
#include <stdlib.h>
#include <wchar.h>
#include <string.h>

void function_bad(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, input);
    
    wchar_t* ptr = buffer;
    wmemcmp(ptr, L"test", sizeof(ptr)); // Vulnerable: sizeof(ptr) is 8 on 64-bit
}

void function_good(wchar_t* input) {
    wchar_t buffer[100];
    wcscpy(buffer, input);
    
    wchar_t* ptr = buffer;
    wmemcmp(ptr, L"test", sizeof(buffer)); // Safe: sizeof(buffer) is 200 on 64-bit
}

int main(int argc, char* argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good(argv[1]);
    
    return 0;
}
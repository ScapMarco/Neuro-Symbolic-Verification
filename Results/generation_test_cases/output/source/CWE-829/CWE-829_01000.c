#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include <string.h>

void function_bad(const char* input) {
    void* handle = dlopen(input, RTLD_LAZY);
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    dlclose(handle);
}

void function_good(const char* input) {
    char safe_path[256] = "/usr/lib/";
    strncat(safe_path, input, sizeof(safe_path) - strlen(safe_path) - 1);
    void* handle = dlopen(safe_path, RTLD_LAZY);
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    dlclose(handle);
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    function_bad(argv[1]);
    function_good("libm.so.6");
    return 0;
}
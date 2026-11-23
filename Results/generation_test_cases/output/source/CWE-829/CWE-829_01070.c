#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include <string.h>

void function_bad(const char *input) {
    void *handle;
    char lib_path[256];
    
    snprintf(lib_path, sizeof(lib_path), "/tmp/%s", input);
    handle = dlopen(lib_path, RTLD_LAZY);
    
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    
    dlclose(handle);
}

void function_good(const char *input) {
    void *handle;
    char safe_lib_path[256];
    
    snprintf(safe_lib_path, sizeof(safe_lib_path), "/usr/lib/%s", input);
    handle = dlopen(safe_lib_path, RTLD_LAZY);
    
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    
    dlclose(handle);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        return 1;
    }
    
    function_bad(argv[1]);
    function_good("safe_lib.so");
    
    return 0;
}
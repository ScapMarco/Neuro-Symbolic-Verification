#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include <string.h>

void function_bad(const char *input) {
    void *handle;
    char lib_path[256];
    
    snprintf(lib_path, sizeof(lib_path), "/tmp/%s.so", input);
    handle = dlopen(lib_path, RTLD_LAZY);
    
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    
    dlclose(handle);
}

void function_good() {
    void *handle;
    const char *safe_lib = "/lib/libc.so.6";
    
    handle = dlopen(safe_lib, RTLD_LAZY);
    
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    
    dlclose(handle);
}

int main(int argc, char *argv[]) {
    if (argc < 2) {
        fprintf(stderr, "Usage: %s <library_name>\n", argv[0]);
        return 1;
    }
    
    function_bad(argv[1]);
    function_good();
    
    return 0;
}
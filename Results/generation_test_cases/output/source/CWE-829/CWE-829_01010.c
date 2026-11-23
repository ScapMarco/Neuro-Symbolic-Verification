#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include <string.h>

void* function_bad(const char* input) {
    void* handle;
    char library_path[256];
    
    snprintf(library_path, sizeof(library_path), "/tmp/%s.so", input);
    handle = dlopen(library_path, RTLD_LAZY);
    
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return NULL;
    }
    
    return handle;
}

void* function_good() {
    void* handle;
    const char* safe_library = "/usr/lib/libm.so.6";
    
    handle = dlopen(safe_library, RTLD_LAZY);
    
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return NULL;
    }
    
    return handle;
}

int main(int argc, char** argv) {
    if (argc < 2) {
        return 1;
    }
    
    void* bad_result = function_bad(argv[1]);
    void* good_result = function_good();
    
    if (bad_result) {
        dlclose(bad_result);
    }
    
    if (good_result) {
        dlclose(good_result);
    }
    
    return 0;
}
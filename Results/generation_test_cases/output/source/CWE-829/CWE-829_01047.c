#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include <string.h>

void function_bad(const char *input) {
    void *handle;
    char library_path[256];
    
    snprintf(library_path, sizeof(library_path), "/lib/%s.so", input);
    handle = dlopen(library_path, RTLD_LAZY);
    if (!handle) {
        fprintf(stderr, "Error loading library: %s\n", dlerror());
        return;
    }
    dlclose(handle);
}

void function_good(const char *input) {
    void *handle;
    char safe_library_path[256];
    const char *allowed_libs[] = {"libm.so", "libc.so", "libdl.so"};
    int i;
    int is_allowed = 0;
    
    for (i = 0; i < 3; i++) {
        if (strcmp(input, allowed_libs[i]) == 0) {
            is_allowed = 1;
            break;
        }
    }
    
    if (!is_allowed) {
        fprintf(stderr, "Library not allowed: %s\n", input);
        return;
    }
    
    snprintf(safe_library_path, sizeof(safe_library_path), "/lib/%s", input);
    handle = dlopen(safe_library_path, RTLD_LAZY);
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
    function_good("libm.so");
    
    return 0;
}
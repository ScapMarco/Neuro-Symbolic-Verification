#include <stdio.h>
#include <stdlib.h>
#include <dlfcn.h>
#include <string.h>

void function_bad(const char *input) {
    void *handle;
    char lib_path[256];
    
    snprintf(lib_path, sizeof(lib_path), "/lib/%s.so", input);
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
    const char *whitelist[] = {"libm", "libc", "libdl", NULL};
    int valid = 0;
    
    for (int i = 0; whitelist[i] != NULL; i++) {
        if (strcmp(input, whitelist[i]) == 0) {
            valid = 1;
            break;
        }
    }
    
    if (!valid) {
        fprintf(stderr, "Invalid library name\n");
        return;
    }
    
    snprintf(safe_lib_path, sizeof(safe_lib_path), "/lib/%s.so", input);
    handle = dlopen(safe_lib_path, RTLD_LAZY);
    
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
    function_good(argv[1]);
    
    return 0;
}
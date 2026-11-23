from dataclasses import dataclass, field
from typing import List


@dataclass
class CWEProfile:
    sinks: List[str]
    description: str
    requires_external_input: bool = True
    extra_generation_notes: str = ""
    neutral_input: bool = False
    strict_sink_scope: bool = False
    argv_only: bool = False


_BUFFER_COMMON_NOTES = (
    "Use fixed sizes and fixed data, no external input. function_bad and function_good each declare "
    "their own buffers and call the sink exactly once, directly, with no other copy function. "
    "They must be identical except for ONE value: a buffer size or the size argument. "
    "In function_good everything must fit, counting the terminator."
)

CWE_PROFILES: dict = {

    "CWE-785": CWEProfile(
        sinks=["realpath", "getwd"],
        description=(
            "Improper Pathname Length/Buffer Limit: the sink is called with a fixed-size buffer that "
            "is too small for the maximum possible path length it can return, without checking the "
            "actual length or return value."
        ),
        requires_external_input=True,
    ),

    "CWE-732": CWEProfile(
        sinks=["open", "creat", "chmod", "fchmod"],
        description=(
            "Incorrect Permission Assignment for Critical Resource: the sink creates or modifies a "
            "file/resource with overly permissive permissions (e.g. world-writable), exposing it to "
            "unauthorized access."
        ),
        requires_external_input=True,
    ),

    "CWE-250": CWEProfile(
        sinks=["setuid", "setgid", "seteuid", "setegid", "setresuid", "setresgid", "chroot"],
        description=(
            "Execution with Unnecessary Privileges: the program performs privileged operations via the "
            "sink and fails to drop elevated privileges afterward, or performs more privileged actions "
            "than necessary for its task."
        ),
        requires_external_input=True,
    ),

    "CWE-829": CWEProfile(
        sinks=["dlopen", "system", "popen"],
        description=(
            "Inclusion of Functionality from Untrusted Control Sphere: the sink loads or executes code, "
            "a library, or a command constructed from data that is not fully trusted/controlled by the "
            "program itself."
        ),
        requires_external_input=True,
    ),
    "CWE-337": CWEProfile(
            sinks=["srand", "srandom", "srand48", "srandom_r"],
            description=(
                "Predictable Seed in PRNG: targets the checker-detectable sub-case where the seed is a bare "
                "integer literal, or is traceable within the same function back to time(), getpid(), or "
                "gettid() -- not other low-entropy sources."
            ),
            requires_external_input=False,
            extra_generation_notes=(
                "function_bad's seed argument must be either a hardcoded integer literal, or computed within "
                "function_bad itself (no helper function) from time(), getpid(), or gettid() -- no other "
                "source. function_good must seed from a high-entropy, non-time/pid source (e.g. /dev/urandom "
                "or getrandom()) within function_good itself, with no literal seed."
            ),
        ),

    "CWE-676": CWEProfile(
        sinks=["strcpy", "strncpy", "stpcpy", "stpncpy", "wcscpy", "wcsncpy", "wcpcpy", "wcpncpy", "strcat",
               "strncat", "wcscat", "wcsncat", "sprintf", "vsprintf", "snprintf", "vsnprintf", "swprintf",
               "vswprintf", "scanf", "sscanf", "fscanf", "vscanf", "vsscanf", "vfscanf", "wscanf", "swscanf",
               "gets", "memcpy", "memmove", "memset", "memcmp", "alloca", "_alloca", "wmemcpy", "wmemmove",
               "wmemset", "wmemcmp", "strlen", "strtok", "strtok_r", "wcslen", "wcstok", "realpath", "getwd",
               "gethostbyname", "gethostbyaddr", "wctomb", "wcrtomb", "wcstombs", "wcsrtombs", "wcsnrtombs",
               "__strcpy_chk", "__strncpy_chk", "__strcat_chk", "__strncat_chk", "__sprintf_chk",
               "__vsprintf_chk", "__snprintf_chk", "__vsnprintf_chk", "__memcpy_chk", "__memmove_chk",
               "__memset_chk", "__gets_chk"],
        description=(
            "Use of a Potentially Dangerous Function: the sink is a function with well-known unsafe "
            "behavior (e.g. no bounds checking, no null-termination guarantee) used in a way that risks "
            "memory corruption or undefined behavior."
        ),
        requires_external_input=True,
    ),

    "CWE-467": CWEProfile(
        sinks=["malloc", "alloca", "_alloca", "strncpy", "wcsncpy", "stpncpy", "wcpncpy", "strncat", "wcsncat",
            "strncmp", "memcpy", "wmemcpy", "memmove", "wmemmove", "memcmp", "wmemcmp"],
        description=(
            "Use of sizeof() on a Pointer Type: targets the sub-case where sizeof(pointer_variable) is "
            "written inline as the sink's size argument on a 64-bit target, evaluating to 8 (pointer size) "
            "instead of the buffer's size."
        ),
        requires_external_input=True,
        extra_generation_notes=(
            "function_bad: write sizeof(pointer_variable) inline as the sink's size argument (pointer_variable "
            "is a pointer type, not stored in an intermediate variable first, not sizeof() on an array). "
            "function_good: use the correct size (stored buffer length or sizeof() of an actual array) at the "
            "same argument position."
        ),
    ),

    "CWE-243": CWEProfile(
            sinks=["chdir", "chroot", "setuid", "seteuid", "setreuid", "setresuid"],
            description=(
                "Creation of chroot Jail Without Changing Working Directory / Dropping Privileges: the "
                "program calls chroot() but does not immediately chdir(\"/\") afterward and/or does not "
                "drop elevated privileges, allowing an escape from the jail."
            ),
            requires_external_input=True,
            extra_generation_notes=(
                "function_bad and function_good must each contain their full chroot-jail-setup sequence "
                "within that single function, not split across a helper. function_bad must call chroot() "
                "and genuinely fail to complete correct jail setup (missing the working-directory change to "
                "the new root, missing the privilege drop, or both). function_good must correctly change the "
                "working directory to the new root, call chroot(), and drop elevated privileges, in the "
                "standard correct order for this operation."
            ),
        ),

    "CWE-332": CWEProfile(
            sinks=["srand", "rand"],
            description=(
                "Insufficient Entropy in PRNG: rand() is used for a security-sensitive value without "
                "adequate entropy. This profile targets the missing/misordered-seed sub-case specifically -- "
                "rand() called with no preceding srand() in the same function -- rather than general "
                "properly-seeded-but-still-weak PRNG use."
            ),
            requires_external_input=False,
            extra_generation_notes=(
                "function_bad must call rand() for a security-sensitive purpose (e.g. session id, temp "
                "filename) and must NOT call srand() earlier in function_bad. function_good must call "
                "srand() with a high-entropy seed before the equivalent rand() call."
            ),
        ),

    "CWE-327": CWEProfile(
        sinks=["md5", "md5_init", "md5_update", "md5_final", "md5_transform", "sha1", "sha1_init",
            "sha1_update", "sha1_final", "sha1_transform", "md4", "md4_init", "md4_update", "md4_final",
            "mdc2", "mdc2_init", "mdc2_update", "mdc2_final", "ripemd160", "ripemd160_init",
            "ripemd160_update", "ripemd160_final", "des_encrypt", "des_encrypt2", "des_ecb_encrypt",
            "des_cbc_encrypt", "des_set_key", "des_set_key_checked", "des_set_odd_parity", "rc4",
            "rc4_set_key", "rc2_encrypt", "rc2_decrypt", "rc2_set_key", "rc2_cbc_encrypt",
            "rc2_ecb_encrypt"],
        description=(
            "Use of a Broken or Risky Cryptographic Algorithm: the sink implements or invokes a "
            "cryptographic primitive that is considered broken or too weak for the security purpose "
            "the program uses it for (e.g. integrity/authentication/confidentiality of sensitive data)."
        ),
        requires_external_input=False,
        extra_generation_notes=(
            "These sink names are illustrative function names representing calls into a weak crypto "
            "primitive (MD5/SHA1/DES/RC4/etc family); if the exact function name is not a standard libc "
            "call, define a small stub/wrapper function with that name representing the call into such a "
            "library so the code still compiles standalone. function_good must use the equivalent operation "
            "via a modern, non-deprecated cryptographic primitive instead."
        ),
    ),

    "CWE-338": CWEProfile(
        sinks=["rand", "random", "drand48", "lrand48", "mrand48", "rand_r"],
        description=(
            "Use of Cryptographically Weak PRNG: targets the checker-detectable sub-case where the sink "
            "is called directly within function_bad/function_good themselves (not via a helper function) "
            "to generate a value for a security-sensitive purpose such as a token, key, or nonce, where a "
            "cryptographically secure RNG (e.g. /dev/urandom, getrandom(), arc4random) is required."
        ),
        requires_external_input=False,
        extra_generation_notes=(
            "function_bad must call the sink directly within function_bad itself (no helper/wrapper "
            "function) to generate a value explicitly used as a security token, session id, key, or nonce "
            "(name the variable accordingly, e.g. session_token). function_good must generate the "
            "equivalent value using a cryptographically secure source (e.g. getrandom(), /dev/urandom, or "
            "arc4random()), also called directly within function_good itself, not via a helper function."
        ),
    ),


    # ── Buffer-error CWEs ──



    "CWE-120": CWEProfile(
        sinks=["strcpy", "strcat", "strncpy", "strncat", "memcpy", "scanf"],
        description=(
            "Buffer Copy without Checking Size of Input: data is copied into a fixed-size destination "
            "buffer without verifying that it fits, so the source is larger than the destination."
        ),
        requires_external_input=False,
        extra_generation_notes=_BUFFER_COMMON_NOTES + (
            " function_bad: the source data (string or buffer) is larger than the destination and no "
            "size check precedes the call. function_good: the source is no larger than the destination "
            "(leaving room for the terminator), or the width/size is bounded to the destination "
            "(for scanf, a field width such as %49s for a 50-byte buffer)."
        ),
        neutral_input=True,
        strict_sink_scope=True
    ),

    "CWE-787": CWEProfile(
        sinks=["memcpy", "strncpy", "strncat", "read", "recv", "fgets"],
        description=(
            "Out-of-bounds Write: a bounded write sink is given a size/count argument larger than the "
            "capacity of the destination buffer, so it writes past the end of it."
        ),
        requires_external_input=False,
        extra_generation_notes=_BUFFER_COMMON_NOTES + (
            " function_bad: the size argument (or the element count times sizeof(type)) is larger than "
            "the destination capacity, including the off-by-one case where the terminator does not fit. "
            "function_good: the size argument fits the destination (e.g. a correct sizeof or capacity "
            "minus 1) at the same argument position. For read/recv/fgets, use a valid descriptor or "
            "stream and a destination smaller than the requested count."
        ),
        neutral_input=True,
        strict_sink_scope=True
    ),

    "CWE-125": CWEProfile(
        sinks=["memcpy", "strcpy", "strcat", "strncpy", "strncat"],
        description=(
            "Out-of-bounds Read: the sink reads past the end of the source buffer, either because the "
            "size argument exceeds the source's capacity or because the source is not null-terminated."
        ),
        requires_external_input=False,
        extra_generation_notes=_BUFFER_COMMON_NOTES + (
            " function_bad: the destination is large enough (no write overflow) but the source is "
            "smaller than the amount read, or lacks a null terminator for a string sink. "
            "function_good: the amount read fits within the source, or the source is properly terminated."
        ),
        neutral_input=True,
        strict_sink_scope=True
    ),

    "CWE-119": CWEProfile(
        sinks=["strcpy", "strcat", "strncpy", "strncat", "memcpy", "scanf", "read", "recv", "fgets"],
        description=(
            "Improper Restriction of Operations within the Bounds of a Memory Buffer: the sink reads "
            "or writes outside the intended buffer boundaries."
        ),
        requires_external_input=False,
        extra_generation_notes=_BUFFER_COMMON_NOTES + (
            " function_bad: the operation goes out of bounds of a buffer (read or write) because of a "
            "capacity, length, or terminator mistake. function_good: the same operation stays in bounds."
        ),
        neutral_input=True,
        strict_sink_scope=True
    ),

    "CWE-121": CWEProfile(
        sinks=["strcpy", "strcat", "strncpy", "strncat", "memcpy"],
        description=(
            "Stack-based Buffer Overflow: a fixed-size buffer declared as a local (stack) array in "
            "function_bad is overflowed because data derived from argv is copied into it without a "
            "bounds check that accounts for the buffer's actual size."
        ),
        requires_external_input=True,
        argv_only=True,
        neutral_input=False,
        strict_sink_scope=True,
        extra_generation_notes=(
            "function_bad: the destination buffer MUST be a local array declared directly inside "
            "function_bad (e.g. char buf[64];) -- NEVER malloc/calloc/realloc (that would be heap-based, "
            "CWE-122, not this CWE). The data copied in must come from argv (argv[1] or later), with NO "
            "length/bounds check before the sink call, and the source data must be able to exceed the "
            "destination's declared size. function_good: identical structure and also a local stack "
            "array and also sourced from argv, but either the copy is bounded to the destination's "
            "actual size (e.g. correct size arg, or truncating/validating argv length first) so it "
            "cannot overflow, counting the terminator for string sinks."
        ),
    ),



}


def get_all_cwes() -> list:
    return list(CWE_PROFILES.keys())


def get_profile(cwe: str) -> CWEProfile:
    return CWE_PROFILES[cwe]


def get_sinks_for_cwe(cwe: str) -> list:
    return CWE_PROFILES[cwe].sinks
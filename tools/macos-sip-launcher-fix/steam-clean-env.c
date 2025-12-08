/*
 * steam-clean-env: Minimal universal (arm64 + x86_64, non-arm64e) wrapper
 * for launching Steam games on Apple Silicon macOS with SIP disabled.
 *
 * When SIP is disabled, macOS stops stripping DYLD_INSERT_LIBRARIES on
 * arm64e system binaries (such as /bin/sh). Steam's steamloader.dylib lacks
 * an arm64e slice, causing /bin/sh calls inside Paradox Launcher (e.g.
 * `ioreg` for machineId) to abort with SIGABRT.
 *
 * Because this wrapper is compiled as arm64/x86_64 (not arm64e), dyld loads
 * Steam's dylibs cleanly into this process, which then unsets the DYLD
 * injection variables before exec'ing the real game/launcher command.
 */

#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(int argc, char *argv[]) {
    unsetenv("DYLD_INSERT_LIBRARIES");
    unsetenv("STEAM_DYLD_INSERT_LIBRARIES");

    if (argc < 2) {
        fprintf(stderr, "Usage: %s <command> [args...]\n", argv[0]);
        return 1;
    }

    execvp(argv[1], &argv[1]);
    perror("execvp");
    return 127;
}

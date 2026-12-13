#import "DeviceController.h"
#import <spawn.h>
#import <sys/wait.h>
#import <unistd.h>
#import <errno.h>

#define POSIX_SPAWN_PERSONA_FLAGS_OVERRIDE 1

extern int posix_spawnattr_set_persona_np(
    const posix_spawnattr_t * __restrict,
    uid_t,
    uint32_t
);
extern int posix_spawnattr_set_persona_uid_np(
    const posix_spawnattr_t * __restrict,
    uid_t
);
extern int posix_spawnattr_set_persona_gid_np(
    const posix_spawnattr_t * __restrict,
    gid_t
);

@implementation DeviceController

- (BOOL)rebootDevice {
    NSString *helperPath = [[NSBundle mainBundle] pathForResource:@"RebootRootHelper" ofType:nil];
    if (helperPath.length == 0) {
        NSLog(@"[RebootNow] RebootRootHelper is missing from the app bundle.");
        return NO;
    }

    posix_spawnattr_t attributes;
    int result = posix_spawnattr_init(&attributes);
    if (result != 0) {
        NSLog(@"[RebootNow] posix_spawnattr_init failed: %d", result);
        return NO;
    }

    posix_spawnattr_set_persona_np(&attributes, 99, POSIX_SPAWN_PERSONA_FLAGS_OVERRIDE);
    posix_spawnattr_set_persona_uid_np(&attributes, 0);
    posix_spawnattr_set_persona_gid_np(&attributes, 0);

    char *argv[] = {(char *)helperPath.fileSystemRepresentation, NULL};
    pid_t child = 0;
    extern char **environ;
    result = posix_spawn(&child, helperPath.fileSystemRepresentation, NULL, &attributes, argv, environ);
    posix_spawnattr_destroy(&attributes);

    if (result != 0) {
        NSLog(@"[RebootNow] posix_spawn failed: %d", result);
        return NO;
    }

    int status = 0;
    if (waitpid(child, &status, 0) == -1) {
        NSLog(@"[RebootNow] waitpid failed: %d", errno);
        return NO;
    }

    return WIFEXITED(status) && WEXITSTATUS(status) == 0;
}

@end

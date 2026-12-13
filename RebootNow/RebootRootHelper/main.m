#import <Foundation/Foundation.h>
#import <sys/reboot.h>

int main(int argc, char *argv[], char *envp[]) {
    @autoreleasepool {
        reboot(0);
        return 0;
    }
}

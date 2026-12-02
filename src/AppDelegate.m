#import "AppDelegate.h"
#import "ViewController.h"

@implementation AppDelegate

@synthesize window = _window;

- (void)dealloc {
    [_window release];
        [super dealloc];
        }

        - (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
            [[UIApplication sharedApplication] setStatusBarHidden:YES];
                self.window = [[[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]] autorelease];
                    ViewController *vc = [[[ViewController alloc] init] autorelease];
                        self.window.rootViewController = vc;
                            [self.window makeKeyAndVisible];
                                return YES;
                                }

                                - (UIInterfaceOrientationMask)application:(UIApplication *)application supportedInterfaceOrientationsForWindow:(UIWindow *)window {
                                    return UIInterfaceOrientationMaskLandscape;
                                    }

                                    @end
#import <UIKit/UIKit.h>
#import "AxsAlertGlowConfig.h"
#import "AxsAlertGlowPrivate.h"

// This sample matches the default SpringBoard filter. Replace both together.
%hook SpringBoard

- (void)applicationDidFinishLaunching:(id)application {
    %orig;
    if (![[AxsAlertGlowConfig axs_alertglow_shared] axs_alertglow_isEnabled]) {
        return;
    }
    // Add the plugin's launch behavior here.
}

%end

%ctor {
    @autoreleasepool {
        // Readers load a snapshot; they never write default preferences.
        [AxsAlertGlowConfig axs_alertglow_shared];
    }
}

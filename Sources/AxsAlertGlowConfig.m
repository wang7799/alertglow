#import "AxsAlertGlowConfig.h"
#import "AxsAlertGlowPreferences.h"

@interface AxsAlertGlowConfig ()
@property (atomic, copy) NSDictionary *snapshot;
@property (nonatomic, strong) dispatch_queue_t reloadQueue;
@end

static void axs_alertglow_preferencesDidChange(CFNotificationCenterRef center, void *observer,
                                          CFStringRef name, const void *object, CFDictionaryRef info) {
    AxsAlertGlowConfig *config = (__bridge AxsAlertGlowConfig *)observer;
    dispatch_async(config.reloadQueue, ^{
        [config axs_alertglow_reload];
    });
}

@implementation AxsAlertGlowConfig

+ (instancetype)axs_alertglow_shared {
    static AxsAlertGlowConfig *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[self alloc] init];
    });
    return instance;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _reloadQueue = dispatch_queue_create("com.axs.alertglow.preferences", DISPATCH_QUEUE_SERIAL);
        [self axs_alertglow_reload];
        CFNotificationCenterAddObserver(CFNotificationCenterGetDarwinNotifyCenter(),
            (__bridge const void *)self, axs_alertglow_preferencesDidChange,
            (__bridge CFStringRef)AxsAlertGlowPreferencesChanged, NULL,
            CFNotificationSuspensionBehaviorDeliverImmediately);
        // Close the window between the first read and observer registration.
        dispatch_async(_reloadQueue, ^{ [self axs_alertglow_reload]; });
    }
    return self;
}

- (void)axs_alertglow_reload {
    self.snapshot = axs_alertglow_readPreferences();
    dispatch_async(dispatch_get_main_queue(), ^{
        [[NSNotificationCenter defaultCenter] postNotificationName:AxsAlertGlowPreferencesChanged object:self];
    });
}

- (id)axs_alertglow_valueForKey:(NSString *)key defaultValue:(id)defaultValue {
    return self.snapshot[key] ?: defaultValue;
}

- (BOOL)axs_alertglow_isEnabled {
    id value = [self axs_alertglow_valueForKey:@"enabled" defaultValue:@(NO)];
    return [value isKindOfClass:[NSNumber class]] ? [value boolValue] : NO;
}

- (void)dealloc {
    CFNotificationCenterRemoveEveryObserver(CFNotificationCenterGetDarwinNotifyCenter(),
                                            (__bridge const void *)self);
}

@end

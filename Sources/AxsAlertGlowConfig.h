#pragma once

#import <Foundation/Foundation.h>

@interface AxsAlertGlowConfig : NSObject
+ (instancetype)axs_alertglow_shared;
- (BOOL)axs_alertglow_isEnabled;
- (id)axs_alertglow_valueForKey:(NSString *)key defaultValue:(id)defaultValue;
- (void)axs_alertglow_reload;
@end

#pragma once

#import <Preferences/PSTableCell.h>
#import <Preferences/PSSpecifier.h>
#include <math.h>

@protocol AxsAlertGlowSliderCellHandler <NSObject>
- (double)axs_alertglow_sliderValueForSpecifier:(PSSpecifier *)specifier;
- (void)axs_alertglow_setSliderValue:(double)value specifier:(PSSpecifier *)specifier;
@end

@interface AxsAlertGlowSliderCell : PSTableCell
@property (nonatomic, weak) id<AxsAlertGlowSliderCellHandler> handler;
- (void)axs_alertglow_reloadState;
@end

//
//  AnalogC.h
//  Analog
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

#pragma mark - Lock Screen clock

/// The system's digital clock.
@interface CSProminentTimeView : UIView
@property (nonatomic, copy, nullable) NSDate *date;
@end

/// Blends its contents into the wallpaper.
@interface BSUIVibrancyEffectView : UIView
@property (nonatomic, setter=setIsEnabled:) BOOL isEnabled;
@end

/// Holds the clock, the date and the widgets.
@interface CSProminentDisplayView : UIView
@property (nonatomic, readonly, nullable) BSUIVibrancyEffectView *vibrancyEffectView;
@property (nonatomic, readonly, nullable) BSUIVibrancyEffectView *timeVibrancyEffectView; // iOS 18+. Before, the clock shares `vibrancyEffectView` with the date
@end

@interface CSProminentDisplayViewController : UIViewController
@property (null_resettable, nonatomic, strong) CSProminentDisplayView *view;
@end

/// Decides where the clock, the date and the widgets go.
@interface CSProminentLayoutController : NSObject
@end

@interface SBFLockScreenDateViewController : UIViewController
@end

/// iOS 15's digital clock, with the date below it. Later versions keep it, but draw the clock with the classes above.
@interface SBFLockScreenDateView : UIView
@property (nonatomic, strong, nullable) NSDate *date;
@property (nonatomic) double alignmentPercent;
- (nullable UIView *)_timeLabel;
@end

@interface CSCoverSheetViewController : UIViewController
- (nullable SBFLockScreenDateView *)dateView;
@end

/// The Lock Screen itself.
@interface CSCoverSheetView : UIView
@property (nonatomic, strong, nullable) UIView *dateView;
@property (nonatomic, readonly, nullable) UIView *wallpaperFloatingLayerContainerView; // iOS 16+. The wallpaper's subject, for the depth effect
@end

#pragma mark - Materials

@interface MTMaterialView : UIView
+ (nullable instancetype)materialViewWithRecipe:(NSInteger)recipe configuration:(NSInteger)configuration;
@end

NS_ASSUME_NONNULL_END

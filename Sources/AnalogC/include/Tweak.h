#import "ALLocalisation.h"
#import <UIKit/UIKit.h>
#import <rootless.h>

@interface MTMaterialView : UIView
@property (assign,nonatomic) long long recipe;
+ (instancetype)materialViewWithRecipe:(long long)arg1 configuration:(long long)arg2;
@end

@interface SBLockScreenManager : NSObject
+ (instancetype)sharedInstance;
- (UIColor *)averageColorForCurrentWallpaperInScreenRect:(CGRect)arg1;
@end

@interface SBUIProudLockIconView : UIView
@property (assign,nonatomic) long long state;
@end

@interface CSCombinedListViewController : UIViewController
- (void)_updateListViewContentInset;
- (void)_layoutListView;
- (UIEdgeInsets)_listViewDefaultContentInsets;
@end

//Private
@interface UIViewController (Private)
- (BOOL)_canShowWhileLocked;
@end

@interface UIDevice (Private)
+ (BOOL)currentIsIPad;
@end

@interface SBFLockScreenDateViewController : UIViewController
@end

@interface SBFLockScreenDateView : UIView
- (CGRect)presentationExtentForAlignmentPercent:(double)arg1 ;
@end

@interface CSCoverSheetView : UIView
@property (nonatomic,retain) SBFLockScreenDateView* dateView;
@property (nonatomic,readonly) UIView * slideableContentView;
- (void)setDateView:(SBFLockScreenDateView *)view;
- (CGRect)_dateViewFrameForPageAlignment:(long long)arg1 pageRelativeScrollOffset:(double)arg2 outAlignmentPercent:(double*)arg3;
@end

@interface BSUIVibrancyEffectView : UIView
- (void)setIsEnabled:(BOOL)isEnabled;
@end

@interface CSProminentTimeView: UIView
@end

@interface CSProminentDisplayView : UIView
@property (nonatomic,readonly) BSUIVibrancyEffectView * vibrancyEffectView;
@end

@interface CSProminentLayoutController : NSObject
-(double)timeElementBoundingTopY;
@end

@interface CSProminentDisplayViewController : UIViewController
@end

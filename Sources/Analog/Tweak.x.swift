import Orion
import AnalogC
import UIKit
import GSCore

struct MainGroup: HookGroup { }
struct iOS1415Group: HookGroup { }
struct iOS16Group: HookGroup { }

let ANALOG_TIME_SIZE: CGFloat = 200.0
let ANALOG_TIME_PADDING: CGFloat = 50.0

class CSProminentDisplayViewHook: ClassHook<UIView> {
    typealias Group = iOS16Group
    static let targetName: String = "CSProminentDisplayView"

    // Disable the system vibrancy effect.
    func setTimeView(_ view: UIView) {
        orig.setTimeView(view)
        target.vibrancyEffectView.setIsEnabled(false)
    }
}

// TODO: - I'd prefer to hook `CSProminentDisplayView's setTimeView` method and set custom timeView instance,
// but will require some extra effort.
class CSProminentTimeViewHook: ClassHook<CSProminentTimeView> {
    typealias Group = iOS16Group
    
    @Property(.nonatomic, .retain)
    private var analogClockView: ALClockBaseView = .init(
        frame: CGRect(
            x: 0,
            y: 0,
            width: ANALOG_TIME_SIZE,
            height: ANALOG_TIME_SIZE
        )
    )
    
    // Add custom analog clock view to hierachy.
    func initWithDate(_ date: NSDate, font arg2: UIFont, textColor arg3: UIColor) -> Target? {
        let target = orig.initWithDate(date, font: arg2, textColor: arg3)
        target?.addSubview(analogClockView)
        return target
    }
    
    // Ensure bounds are always based on analog clock subview.
    func layoutSubviews() {
        orig.layoutSubviews()
        target.bounds = analogClockView.bounds
    }
    
    // Prevent original time view from being added.
    func addSubview(_ view: UIView) {
        guard (view != Ivars<UIView>(target)._textLabel) else { return }
        orig.addSubview(view)
    }
    
    // IDK if this works, the goal is to update clock during AOD, but I don't have device to test.
    func _updateTimeString() {
        orig._updateTimeString()
        analogClockView.updateTime()
    }
}

// Update these values to element offsets are correct.
class CSProminentLayoutControllerHook: ClassHook<CSProminentLayoutController> {
    typealias Group = iOS16Group
    
    class func timeTightBoundingHeight() -> Double {
        return ANALOG_TIME_SIZE + ANALOG_TIME_PADDING
    }
    
    func timeElementBoundingHeight() -> Double {
        return ANALOG_TIME_SIZE + ANALOG_TIME_PADDING
    }
    
    func complicationElementBoundingTopY() -> Double {
        target.timeElementBoundingTopY() + timeElementBoundingHeight()
    }
}

class SBFLockScreenDateViewControllerHook_1: ClassHook<SBFLockScreenDateViewController> {
    typealias Group = iOS1415Group
    
    @Property(.nonatomic, .retain)
    private var analogClockView: ALClockBaseView = .init(
        frame: CGRect(
            x: 0,
            y: 0,
            width: ANALOG_TIME_SIZE,
            height: ANALOG_TIME_SIZE
        )
    )

    func viewDidLoad() {
        orig.viewDidLoad()
        target.view?.addSubview(analogClockView)
    }
}

class SBFLockScreenDateViewControllerHook_2: ClassHook<SBFLockScreenDateViewController> {
    typealias Group = MainGroup
    
    func _startUpdateTimer() {
        orig._startUpdateTimer()
        NotificationCenter.default.post(name: NSNotification.Name("Analog_StartTimer"), object: nil)
    }

    func _stopUpdateTimer() {
        orig._stopUpdateTimer()
        NotificationCenter.default.post(name: NSNotification.Name("Analog_StopTimer"), object: nil)
    }
}

struct Analog: Tweak {

    init() {
//        if PreferenceValues.shared.isEnabledTweak {
            MainGroup().activate()
            if #available(iOS 16, *) {
                iOS16Group().activate()
            } else {
                iOS1415Group().activate()
            }
//        }
    }
}

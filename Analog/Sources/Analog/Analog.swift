//
//  Analog.swift
//  Analog
//

import AnalogC
import UIKit

// MARK: - Tweak

@objc(AnalogTweak)
@objcMembers
public final class AnalogTweak: NSObject {

    public static func setup() {
        PreferenceManager.shared.loadSettings()
        guard PreferenceManager.shared.settings.isEnabled else { return }

        ClockHooks.activate()
        TimerHooks.activate()
        if PreferenceManager.shared.settings.isAlwaysInFront {
            DepthHooks.activate()
        }
        if #available(iOS 26.0, *) {
            StretchHooks.activate()
        }
        if #available(iOS 27.0, *) {
            LayoutHooks.activate()
        } else {
            LegacyLayoutHooks.activate()
        }
    }
}

//
//  StretchHooks.swift
//  Analog
//

import AnalogC
import CydiaSubstrate
import Shook
import UIKit

/// From iOS 26 the digital clock can stretch to fill the wallpaper's empty space, which would move the widgets.
@HookGroup
final class StretchHooks {

    @ClassHook("CSProminentTimeView", type: CSProminentTimeView.self)
    final class CSProminentTimeView_Hook {

        @Hook("supportsAdaptiveTextHeight")
        func supportsAdaptiveTextHeight() -> Bool {
            false
        }
    }
}

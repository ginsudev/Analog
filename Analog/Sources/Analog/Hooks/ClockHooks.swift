//
//  ClockHooks.swift
//  Analog
//

import AnalogC
import CydiaSubstrate
import Shook
import UIKit

/// Replaces the digital clock. The new one goes inside the old one, so it moves and fades with it.
@HookGroup
final class ClockHooks {

    @ClassHook("CSProminentTimeView", type: CSProminentTimeView.self)
    final class CSProminentTimeView_Hook {
        @Property private var clock: ClockView = .init()

        @Hook("layoutSubviews")
        func layoutSubviews() {
            orig.layoutSubviews()
            if clock.superview !== target {
                target.addSubview(clock)
                ClockManager.shared.add(clock, date: target.date)
            }
            // The digits. `textLabel` isn't always a view from iOS 18.
            target.subviews.filter { $0 !== clock }.forEach { $0.isHidden = true }
            clock.center = CGPoint(x: target.bounds.midX, y: target.bounds.midY)
        }

        @Hook("setDate:")
        func setDate(_ date: NSDate?) {
            orig.setDate(date)
            guard let date else { return }
            ClockManager.shared.update(clock, to: date as Date)
        }
    }

    @ClassHook("CSProminentDisplayViewController", type: CSProminentDisplayViewController.self)
    final class CSProminentDisplayViewController_Hook {

        /// Stops the clock blending into the wallpaper, which would remove its colours.
        /// iOS turns it back on here each time the wallpaper's colours change.
        @Hook("_updateViewColors")
        func updateViewColors() {
            orig.updateViewColors()
            if #available(iOS 18.0, *) {
                target.view.timeVibrancyEffectView?.isEnabled = false
            } else {
                target.view.vibrancyEffectView?.isEnabled = false
            }
        }
    }
}

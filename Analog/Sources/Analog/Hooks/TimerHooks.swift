//
//  TimerHooks.swift
//  Analog
//

import AnalogC
import CydiaSubstrate
import Shook
import UIKit

/// Ticks only while the Lock Screen's own clock does, to save power.
@HookGroup
final class TimerHooks {

    @ClassHook("SBFLockScreenDateViewController", type: SBFLockScreenDateViewController.self)
    final class SBFLockScreenDateViewController_Hook {

        @Hook("_startUpdateTimer")
        func startUpdateTimer() {
            orig.startUpdateTimer()
            ClockManager.shared.start()
        }

        @Hook("_stopUpdateTimer")
        func stopUpdateTimer() {
            orig.stopUpdateTimer()
            ClockManager.shared.stop()
        }
    }
}

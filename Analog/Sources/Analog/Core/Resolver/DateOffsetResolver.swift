//
//  DateOffsetResolver.swift
//  Analog
//

import AnalogC
import UIKit

/// How far the date and the notifications move down on iOS 15, as the clock is taller than the digits.
enum DateOffsetResolver {
    /// The digits have empty space below them, but the clock doesn't.
    private static let spacing: CGFloat = 20

    static func resolve(for dateView: SBFLockScreenDateView) -> CGFloat {
        guard let timeLabel = dateView._timeLabel() else { return 0 }
        return max(0, ClockView.size + spacing - timeLabel.bounds.height)
    }
}

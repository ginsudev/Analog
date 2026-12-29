//
//  DateViewHooks.swift
//  Analog
//

import AnalogC
import CydiaSubstrate
import Shook
import UIKit

/// iOS 15 only, where one view holds the digital clock with the date below it.
@HookGroup
final class DateViewHooks {

    @ClassHook("SBFLockScreenDateView", type: SBFLockScreenDateView.self)
    final class SBFLockScreenDateView_Hook {
        @Property private var clock: ClockView = .init()

        @Hook("layoutSubviews")
        func layoutSubviews() {
            orig.layoutSubviews()
            if clock.superview !== target {
                target.addSubview(clock)
                ClockManager.shared.add(clock, date: target.date)
            }
            target._timeLabel()?.isHidden = true
            // From -1 for the left edge to 1 for the right, as the clock moves aside in landscape.
            let position = (1 + target.alignmentPercent) / 2
            clock.center = CGPoint(
                x: ClockView.size / 2 + (target.bounds.width - ClockView.size) * position,
                y: ClockView.size / 2
            )
        }

        @Hook("_updateLabelAlpha")
        func updateLabelAlpha() {
            orig.updateLabelAlpha()
            clock.alpha = target._timeLabel()?.alpha ?? 1
        }

        /// The date, or what replaces it for a moment, like the battery level.
        @Hook("_subtitleViewFrameForView:alignmentPercent:")
        func subtitleFrame(_ view: UIView?, _ alignmentPercent: CGFloat) -> CGRect {
            orig.subtitleFrame(view, alignmentPercent).offsetBy(dx: 0, dy: DateOffsetResolver.resolve(for: target))
        }
    }

    @ClassHook("CSCoverSheetViewController", type: CSCoverSheetViewController.self)
    final class CSCoverSheetViewController_Hook {

        /// The top of the notifications. In landscape they're beside the clock, so they can stay where they are.
        @Hook("listMinY")
        func listMinY() -> CGFloat {
            let minY = orig.listMinY()
            guard
                let dateView = target.dateView(),
                target.view.bounds.height > target.view.bounds.width
            else { return minY }
            return minY + DateOffsetResolver.resolve(for: dateView)
        }
    }
}

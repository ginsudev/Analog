//
//  DepthHooks.swift
//  Analog
//

import AnalogC
import CydiaSubstrate
import Shook
import UIKit

/// Turns off the depth effect by keeping the clock in front of the wallpaper's subject. The subject can cover much
/// more of this clock than of the digital one, as it's taller.
@HookGroup
final class DepthHooks {

    @ClassHook("CSCoverSheetView", type: CSCoverSheetView.self)
    final class CSCoverSheetView_Hook {

        @Hook("_orderSubviews")
        func orderSubviews() {
            orig.orderSubviews()
            guard
                let subject = target.wallpaperFloatingLayerContainerView,
                let container = subject.superview,
                let clock = container.subviews.first(where: { target.dateView?.isDescendant(of: $0) == true })
            else { return }
            container.insertSubview(subject, belowSubview: clock)
        }
    }
}

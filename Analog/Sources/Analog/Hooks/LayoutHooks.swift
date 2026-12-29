//
//  LayoutHooks.swift
//  Analog
//

import AnalogC
import CydiaSubstrate
import Shook
import UIKit

/// Makes room for the clock. The widgets and the notifications follow from these frames.
@HookGroup
final class LayoutHooks {

    @ClassHook("CSProminentLayoutController", type: CSProminentLayoutController.self)
    final class CSProminentLayoutController_Hook {

        @Hook("_frameForElement:withBoundingRect:variant:device:")
        func frame(_ element: UInt, _ boundingRect: CGRect, _ variant: UInt, _ device: AnyObject?) -> CGRect {
            ElementFrameResolver.resolve(element: element, variant: variant) {
                orig.frame($0, boundingRect, $1, device)
            }
        }
    }
}

/// The same, for iOS 26 and earlier.
@HookGroup
final class LegacyLayoutHooks {

    @ClassHook("CSProminentLayoutController", type: CSProminentLayoutController.self)
    final class CSProminentLayoutController_Hook {

        @Hook("_frameForElement:withBoundingRect:variant:")
        func frame(_ element: UInt, _ boundingRect: CGRect, _ variant: UInt) -> CGRect {
            ElementFrameResolver.resolve(element: element, variant: variant) {
                orig.frame($0, boundingRect, $1)
            }
        }
    }
}

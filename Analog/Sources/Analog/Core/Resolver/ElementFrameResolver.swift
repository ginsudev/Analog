//
//  ElementFrameResolver.swift
//  Analog
//

import UIKit

/// Finds where the clock and the widgets below it go, from where iOS would put them.
enum ElementFrameResolver {
    private static let time: UInt = 1
    /// The row of widgets below the clock.
    private static let widgets: UInt = {
        if #available(iOS 27.0, *) { return 16 }
        return 8
    }()

    /// The space that iOS sets aside for an element.
    private static let regular: UInt = 0
    /// Just the visible part of the element.
    private static let tight: UInt = 1

    /// - Parameter original: iOS's own frame for an element and a variant.
    static func resolve(element: UInt, variant: UInt, original: (_ element: UInt, _ variant: UInt) -> CGRect) -> CGRect {
        var frame = original(element, variant)
        guard variant == regular || variant == tight else { return frame }

        switch element {
        case time:
            // Starts where the digits did, just below the date.
            frame.origin.y = original(time, tight).minY
            frame.size.height = ClockView.size
        case widgets:
            frame.origin.y += ClockView.size - original(time, tight).height
        default:
            break
        }
        return frame
    }
}

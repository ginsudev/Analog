//
//  HandView.swift
//  Analog
//

import UIKit

/// A clock hand that points up, and turns around its bottom end.
final class HandView: UIImageView {
    init(image: UIImage?, size: CGSize) {
        super.init(frame: CGRect(origin: .zero, size: size))
        self.image = image
        layer.anchorPoint = CGPoint(x: 0.5, y: 1)
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    /// - Parameter fraction: How far around the clock to point, where 1 is a full turn.
    func turn(to fraction: CGFloat) {
        transform = CGAffineTransform(rotationAngle: 2 * .pi * fraction)
    }
}

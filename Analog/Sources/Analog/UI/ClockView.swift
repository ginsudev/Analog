//
//  ClockView.swift
//  Analog
//

import AnalogC
import UIKit

final class ClockView: UIView {
    static let size: CGFloat = 200

    private let hourHand = HandView(image: ThemeImageResolver.resolve(.hour), size: CGSize(width: 5, height: 40))
    private let minuteHand = HandView(image: ThemeImageResolver.resolve(.minute), size: CGSize(width: 5, height: 60))
    private let secondHand = HandView(image: ThemeImageResolver.resolve(.second), size: CGSize(width: 2, height: 70))

    init() {
        super.init(frame: CGRect(x: 0, y: 0, width: Self.size, height: Self.size))
        isUserInteractionEnabled = false
        setUpBackground()
        setUpFace()
        setUpHands()
    }

    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}

// MARK: - Time

extension ClockView {
    func show(_ date: Date, withSeconds showsSeconds: Bool) {
        let time = Calendar(identifier: .gregorian).dateComponents([.hour, .minute, .second], from: date)
        let seconds = CGFloat(time.second ?? 0)
        let minutes = CGFloat(time.minute ?? 0) + seconds / 60
        let hours = CGFloat(time.hour ?? 0) + minutes / 60

        hourHand.turn(to: hours / 12)
        minuteHand.turn(to: minutes / 60)
        secondHand.turn(to: seconds / 60)
        secondHand.isHidden = !showsSeconds
    }
}

// MARK: - Set up

private extension ClockView {
    func setUpBackground() {
        let settings = PreferenceManager.shared.settings
        if settings.isBlurEnabled, let blur = MTMaterialView(recipe: 19, configuration: 1) {
            blur.clipsToBounds = true
            blur.layer.cornerRadius = Self.size / 2
            fill(with: blur)
        }
        if settings.borderWidth > 0 {
            let border = UIView()
            border.layer.cornerRadius = Self.size / 2
            border.layer.borderWidth = settings.borderWidth
            border.layer.borderColor = UIColor(cometHex: settings.borderColor).cgColor
            fill(with: border)
        }
    }

    func setUpFace() {
        let face = UIImageView(image: ThemeImageResolver.resolve(.face))
        if let tintColor = PreferenceManager.shared.settings.tintColor {
            face.image = face.image?.withRenderingMode(.alwaysTemplate)
            face.tintColor = UIColor(cometHex: tintColor)
        }
        fill(with: face)
    }

    func setUpHands() {
        let center = UIImageView(image: ThemeImageResolver.resolve(.center))
        center.bounds.size = CGSize(width: 9, height: 9)
        for view in [minuteHand, hourHand, secondHand, center] {
            view.center = CGPoint(x: bounds.midX, y: bounds.midY)
            addSubview(view)
        }
    }

    func fill(with view: UIView) {
        view.frame = bounds
        addSubview(view)
    }
}

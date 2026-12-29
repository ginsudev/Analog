//
//  ALClockHandView.swift
//  Analog
//
//  Created by Noah Little on 22/6/2025.
//

import GSCore
import UIKit

final class ALClockHandView: UIView {
    private let imageView: UIImageView
    private let size: CGSize
    
    init(size: CGSize, imagePath: String) {
        self.imageView = UIImageView(image: .init(named: imagePath))
        self.size = size
        
        super.init(frame: .zero)
        addSubview(imageView)        
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("Not implemented")
    }
    
    override func layoutSubviews() {
        super.layoutSubviews()
        imageView.bounds = .init(origin: .zero, size: size)
        setAnchorPoint(anchorPoint: .init(x: 0.5, y: 1.0), forView: imageView)
        imageView.center = center
    }
    
    private func setAnchorPoint(anchorPoint: CGPoint, forView view: UIView) {
        var newPoint = CGPoint(x: view.bounds.size.width * anchorPoint.x,
                               y: view.bounds.size.height * anchorPoint.y)

        var oldPoint = CGPoint(x: view.bounds.size.width * view.layer.anchorPoint.x,
                               y: view.bounds.size.height * view.layer.anchorPoint.y)

        newPoint = newPoint.applying(view.transform)
        oldPoint = oldPoint.applying(view.transform)

        var position = view.layer.position
        position.x -= oldPoint.x
        position.x += newPoint.x

        position.y -= oldPoint.y
        position.y += newPoint.y

        view.layer.position = position
        view.layer.anchorPoint = anchorPoint
    }
}

extension ALClockHandView {
    
    static func makeSecondsHandView() -> ALClockHandView {
        .init(
            size: .init(width: 2, height: 70),
            imagePath: "/Library/Application Support/Analog/Hands/\(PreferenceValues.shared.handsName)/Seconds.png".rootify
        )
    }
    
    static func makeMinutesHandView() -> ALClockHandView {
        .init(
            size: .init(width: 5, height: 60),
            imagePath: "/Library/Application Support/Analog/Hands/\(PreferenceValues.shared.handsName)/Minute.png".rootify
        )
    }
    
    static func makeHoursHandView() -> ALClockHandView {
        .init(
            size: .init(width: 5, height: 40),
            imagePath: "/Library/Application Support/Analog/Hands/\(PreferenceValues.shared.handsName)/Hour.png".rootify
        )
    }
}

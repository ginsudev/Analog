//
//  UIView+NSLayoutConstraint.swift
//  Analog
//
//  Created by Noah Little on 22/6/2025.
//

import UIKit

extension UIView {
    
    enum Constraint {
        
        static func anchorAll(_ target: UIView, to otherView: UIView) {
            NSLayoutConstraint.activate([
                target.topAnchor.constraint(equalTo: otherView.topAnchor),
                target.leadingAnchor.constraint(equalTo: otherView.leadingAnchor),
                target.trailingAnchor.constraint(equalTo: otherView.trailingAnchor),
                target.bottomAnchor.constraint(equalTo: otherView.bottomAnchor)
            ])
        }
        
        static func anchorCenter(_ target: UIView, to otherView: UIView) {
            NSLayoutConstraint.activate([
                target.centerXAnchor.constraint(equalTo: otherView.centerXAnchor),
                target.centerYAnchor.constraint(equalTo: otherView.centerYAnchor),
            ])
        }
        
        static func setWidth(_ target: UIView, to width: CGFloat) {
            target.widthAnchor.constraint(equalToConstant: width).isActive = true
        }
        
        static func setHeight(_ target: UIView, to height: CGFloat) {
            target.heightAnchor.constraint(equalToConstant: height).isActive = true
        }
    }
}

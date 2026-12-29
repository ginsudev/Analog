//
//  ThemeImageResolver.swift
//  Analog
//

import GSCore
import UIKit

/// Finds a theme's images. People can add their own themes to these folders.
enum ThemeImageResolver {
    enum Image {
        case face
        case hour
        case minute
        case second
        case center
    }

    static func resolve(_ image: Image) -> UIImage? {
        let settings = PreferenceManager.shared.settings
        let path: String
        switch image {
        case .face: path = "Faces/\(settings.faceName)/Face.png"
        case .hour: path = "Hands/\(settings.handsName)/Hour.png"
        case .minute: path = "Hands/\(settings.handsName)/Minute.png"
        case .second: path = "Hands/\(settings.handsName)/Seconds.png"
        case .center: path = "Hands/\(settings.handsName)/Center.png"
        }
        return UIImage(contentsOfFile: "/Library/Application Support/Analog/\(path)".rootify)
    }
}

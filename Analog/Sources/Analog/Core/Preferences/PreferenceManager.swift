//
//  PreferenceManager.swift
//  Analog
//

import Foundation
import GSCore

final class PreferenceManager {
    static let shared = PreferenceManager()

    /// The same file as version 2, so upgrading keeps the settings. It's outside the jailbreak's folder on rootless too.
    private static let path = "/var/mobile/Library/Preferences/com.ginsudev.analogprefs.plist"

    private(set) var settings = Settings(withDictionary: [:])

    private init() { }

    func loadSettings() {
        settings = .init(withDictionary: URL(fileURLWithPath: Self.path).plistDict())
    }
}

/// Apart from `isEnabled` and `isAlwaysInFront`, the keys match version 2's settings.
struct Settings {
    /// Version 2 ignored its own switch, `isEnabledTweak`, and could save it as off without being asked.
    let isEnabled: Bool
    let faceName: String
    let handsName: String
    /// The colour of the face, or nil for the image's own colours.
    let tintColor: String?
    /// 0 for no border.
    let borderWidth: Double
    let borderColor: String
    let isBlurEnabled: Bool
    /// Turns off the depth effect, where the wallpaper's subject can cover the clock.
    let isAlwaysInFront: Bool

    init(withDictionary dict: [String: Any]) {
        func value<T>(_ key: String, _ defaultValue: T) -> T {
            dict[key] as? T ?? defaultValue
        }

        isEnabled = value("isEnabled", true)
        faceName = value("faceName", "Minimal")
        handsName = value("handsName", "Default")
        tintColor = value("isEnabledCustomTint", false) ? value("tintColor", "FFFFFF") : nil
        borderWidth = value("isBorderEnabled", false) ? value("borderWidth", 2) : 0
        borderColor = value("borderColor", "FFFFFF")
        isBlurEnabled = value("isBlurEnabled", false)
        isAlwaysInFront = value("isAlwaysInFront", false)
    }
}

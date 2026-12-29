//
//  PreferenceStorage.swift
//  AnalogPrefs
//

import Comet
import Foundation

final class PreferenceStorage: ObservableObject {
    /// The same file as version 2, so upgrading keeps the settings. It's outside the jailbreak's folder on rootless too.
    private static let registry = "/var/mobile/Library/Preferences/com.ginsudev.analogprefs.plist"

    // Apart from `isEnabled` and `isAlwaysInFront`, the keys match version 2's settings. It ignored its own switch, `isEnabledTweak`,
    // and could save it as off without being asked.
    @Published(key: "isEnabled", registry: registry) var isEnabled = true
    @Published(key: "faceName", registry: registry) var faceName = "Minimal"
    @Published(key: "handsName", registry: registry) var handsName = "Default"
    @Published(key: "isEnabledCustomTint", registry: registry) var isTintEnabled = false
    @Published(key: "tintColor", registry: registry) var tintColor = "FFFFFF"
    @Published(key: "isBorderEnabled", registry: registry) var isBorderEnabled = false
    @Published(key: "borderWidth", registry: registry) var borderWidth = 2.0
    @Published(key: "borderColor", registry: registry) var borderColor = "FFFFFF"
    @Published(key: "isBlurEnabled", registry: registry) var isBlurEnabled = false
    @Published(key: "isAlwaysInFront", registry: registry) var isAlwaysInFront = false
}

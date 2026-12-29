//
//  PreferenceValues.swift
//  Analog
//
//  Created by Noah Little on 29/6/2025.
//

import Foundation
import UIKit
import GSCore

final class PreferenceValues: PreferencesContainer {
    static let shared: PreferenceValues = .init()

    let path: String = "/var/mobile/Library/Preferences/com.ginsudev.analogprefs.plist"
    
    @PreferenceValue("isEnabledTweak") var isEnabledTweak: Bool = true
    @PreferenceValue("isBorderEnabled") var isBorderEnabled: Bool = false
    @PreferenceValue("borderWidth") var borderWidth: CGFloat = 0.0
    @PreferenceValue("borderColor") var borderColor: String = "FFFFFF"
    @PreferenceValue("isBlurEnabled") var isBlurEnabled: Bool = false
    @PreferenceValue("handsName") var handsName: String = "Default"
    @PreferenceValue("faceName") var faceName: String = "Minimal"
    @PreferenceValue("isEnabledCustomTint") var isEnabledCustomTint: Bool = false
    @PreferenceValue("tintColor") var tintColor: String = "FFFFFF"
    
    private init() { }
}

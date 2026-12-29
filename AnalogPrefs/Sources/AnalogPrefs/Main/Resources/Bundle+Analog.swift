//
//  Bundle+Analog.swift
//  AnalogPrefs
//

import Foundation
import GSCore

extension Bundle {
    static var analog: Bundle {
        Bundle(path: "/Library/PreferenceBundles/AnalogPrefs.bundle/".rootify)!
    }
}

//
//  ThemeFolder.swift
//  AnalogPrefs
//

import Foundation
import GSCore

/// A folder of themes. People can add their own.
enum ThemeFolder: String {
    case faces = "Faces"
    case hands = "Hands"

    var path: String {
        "/Library/Application Support/Analog/\(rawValue)".rootify
    }

    var themes: [String] {
        let url = URL(fileURLWithPath: path, isDirectory: true)
        let contents = try? FileManager.default.contentsOfDirectory(
            at: url,
            includingPropertiesForKeys: nil,
            options: .skipsHiddenFiles
        )
        return (contents ?? []).filter(\.hasDirectoryPath).map(\.lastPathComponent).sorted()
    }
}

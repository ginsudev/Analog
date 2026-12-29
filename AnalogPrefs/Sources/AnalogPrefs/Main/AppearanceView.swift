//
//  AppearanceView.swift
//  AnalogPrefs
//

import Comet
import GSCore
import SwiftUI

struct AppearanceView: View {
    @EnvironmentObject var preferenceStorage: PreferenceStorage

    @State private var faces = ThemeFolder.faces.themes
    @State private var hands = ThemeFolder.hands.themes

    var body: some View {
        Form {
            themeSection
            tintSection
            borderSection
            blurSection
            if #available(iOS 16.0, *) {
                depthSection
            }
        }
        .navigationTitle(Copy.appearance)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                AlertRespringButton()
            }
        }
    }
}

private extension AppearanceView {
    var themeSection: some View {
        Section {
            picker(Copy.face, selection: $preferenceStorage.faceName, themes: faces)
            picker(Copy.hands, selection: $preferenceStorage.handsName, themes: hands)
        } footer: {
            Text(String(format: Copy.themeFooter, ThemeFolder.faces.path, ThemeFolder.hands.path))
        }
    }

    var tintSection: some View {
        Section {
            Toggle(isOn: $preferenceStorage.isTintEnabled) {
                SubtitleText(title: Copy.tint, subtitle: Copy.tintDesc)
            }
            if preferenceStorage.isTintEnabled {
                HexColorPicker(selectedColorHex: $preferenceStorage.tintColor.cometHex, title: Copy.tintColor)
            }
        }
    }

    var borderSection: some View {
        Section {
            Toggle(isOn: $preferenceStorage.isBorderEnabled) {
                SubtitleText(title: Copy.border, subtitle: Copy.borderDesc)
            }
            if preferenceStorage.isBorderEnabled {
                DetailedSlider(value: $preferenceStorage.borderWidth, range: 0...20, title: Copy.borderWidth)
                HexColorPicker(selectedColorHex: $preferenceStorage.borderColor.cometHex, title: Copy.borderColor)
            }
        }
    }

    var blurSection: some View {
        Section {
            Toggle(isOn: $preferenceStorage.isBlurEnabled) {
                SubtitleText(title: Copy.blur, subtitle: Copy.blurDesc)
            }
        }
    }

    var depthSection: some View {
        Section {
            Toggle(isOn: $preferenceStorage.isAlwaysInFront) {
                SubtitleText(title: Copy.inFront, subtitle: Copy.inFrontDesc)
            }
        }
    }

    func picker(_ title: String, selection: Binding<String>, themes: [String]) -> some View {
        Picker(title, selection: selection) {
            ForEach(themes, id: \.self) { theme in
                Text(theme)
            }
        }
    }
}

private extension Binding where Value == String {
    /// Comet saves translucent colours as RRGGBBAA, but reads 8 digits as AARRGGBB when its picker opens.
    var cometHex: Binding<String> {
        Binding(
            get: { wrappedValue.count == 8 ? String(wrappedValue.suffix(2) + wrappedValue.prefix(6)) : wrappedValue },
            set: { wrappedValue = $0 }
        )
    }
}

struct AppearanceView_Previews: PreviewProvider {
    static var previews: some View {
        AppearanceView()
            .environmentObject(PreferenceStorage())
    }
}

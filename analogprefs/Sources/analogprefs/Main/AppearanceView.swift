//
//  AppearanceView.swift
//  analogprefs
//
//  Created by Noah Little on 29/6/2025.
//

import SwiftUI
import Comet
import GSCore

struct AppearanceView: View {
    private static let handsPath = "/Library/Application Support/Analog/Hands/".rootify
    private static let facesPath = "/Library/Application Support/Analog/Faces/".rootify
    
    @State private var faces: [String] = []
    @State private var hands: [String] = []

    @EnvironmentObject private var preferenceStorage: PreferenceStorage
    
    var body: some View {
        Form {
            Section {
                Picker("Clock face theme", selection: $preferenceStorage.faceName) {
                    ForEach(faces, id: \.self) { faceName in
                        Text(faceName)
                            .tag(faceName)
                    }
                }
                Picker("Hand theme", selection: $preferenceStorage.handsName) {
                    ForEach(hands, id: \.self) { handName in
                        Text(handName)
                            .tag(handName)
                    }
                }
                
                Toggle("Enable custom tint", isOn: $preferenceStorage.isEnabledCustomTint)
                HexColorPicker(selectedColorHex: $preferenceStorage.tintColor, title: "Custom tint color")
                    .disabled(!preferenceStorage.isEnabledCustomTint)
            } header: {
                Text("Theme")
            } footer: {
                Text(
                    """
                    To add more clock faces or hand themes, add them to \(Self.handsPath) or \(Self.facesPath) directory.
                    """
                )
            }
            
            Section {
                Toggle("Enable border", isOn: $preferenceStorage.isBorderEnabled)
                Group {
                    Slider(value: $preferenceStorage.borderWidth, in: 0...20, step: 1)
                    HexColorPicker(selectedColorHex: $preferenceStorage.borderColor, title: "Border color")
                }
                .disabled(!preferenceStorage.isBorderEnabled)
            } header: {
                Text("Border")
            }
            
            Section {
                Toggle("Enable blured background", isOn: $preferenceStorage.isBlurEnabled)
            } header: {
                Text("Blur")
            }
        }
        .navigationTitle("Appearance")
        .onAppear {
            DispatchQueue.global().async {
                let faceURLs = (try? FileManager.default.contentsOfDirectory(atPath: Self.facesPath)) ?? []
                let handURLs = (try? FileManager.default.contentsOfDirectory(atPath: Self.handsPath)) ?? []

                DispatchQueue.main.async {
                    faces.append(contentsOf: faceURLs)
                    hands.append(contentsOf: handURLs)
                }
            }
        }
    }
}

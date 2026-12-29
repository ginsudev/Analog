import Foundation
import Comet

// MARK: - Internal

final class PreferenceStorage: ObservableObject {
    private static let registry: String = "/var/mobile/Library/Preferences/com.ginsudev.analogprefs.plist"
    /// Welcome to Comet
    /// By @ginsudev
    ///
    /// Mark your preferences with `@Published(key: "someKey", registry: PreferenceStorage.registry)`.
    /// When the value of these properties are changed, they are also saved into the preferences file on disk to persist changes.
    ///
    /// The initial value you initialise your property with is the fallback / default value that will be used if there is no present value for the
    /// given key.
    ///
    /// `@Published(key: _ registry:_)` properties can only store Foundational types that conform
    /// to `Codable` (i.e. `String, Data, Int, Bool, Double, Float`, etc).

    // Preferences
    @Published(key: "isEnabledTweak", registry: registry) var isEnabled = false
    @Published(key: "isBorderEnabled", registry: registry) var isBorderEnabled = false
    @Published(key: "borderWidth", registry: registry) var borderWidth: CGFloat = 0.0
    @Published(key: "borderColor", registry: registry) var borderColor: String = "FFFFFF"
    @Published(key: "isBlurEnabled", registry: registry) var isBlurEnabled = true
    @Published(key: "handsName", registry: registry) var handsName = "Default"
    @Published(key: "faceName", registry: registry) var faceName = "Minimal"
    @Published(key: "isEnabledCustomTint", registry: registry) var isEnabledCustomTint = false
    @Published(key: "tintColor", registry: registry) var tintColor = "FFFFFF"
}

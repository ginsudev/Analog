include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = AnalogPrefs

# Inherited from the root Makefile via `export PACKAGE_VERSION`.
PACKAGE_VERSION ?= 0.0.0

AnalogPrefs_FRAMEWORKS = SwiftUI
AnalogPrefs_FILES = $(shell find Sources/AnalogPrefs -name '*.swift') $(shell find Sources/AnalogPrefsC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
AnalogPrefs_SWIFTFLAGS = -ISources/AnalogPrefsC/include
AnalogPrefs_INSTALL_PATH = /Library/PreferenceBundles
AnalogPrefs_CFLAGS = -fobjc-arc -ISources/AnalogPrefsC/include

include $(THEOS_MAKE_PATH)/bundle.mk

# Inject the package version into the staged bundle's Info.plist.
after-AnalogPrefs-stage::
	@plutil -replace CFBundleShortVersionString -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/AnalogPrefs.bundle/Info.plist"
	@plutil -replace CFBundleVersion -string "$(PACKAGE_VERSION)" \
		"$(THEOS_STAGING_DIR)/Library/PreferenceBundles/AnalogPrefs.bundle/Info.plist"

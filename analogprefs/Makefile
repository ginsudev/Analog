#THEOS_PACKAGE_SCHEME=rootless

ARCHS = arm64 arm64e
TARGET := iphone:clang:17.2:14.5

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = analogprefs

analogprefs_FILES = $(shell find Sources/analogprefs -name '*.swift') $(shell find Sources/analogprefsC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
analogprefs_SWIFTFLAGS = -ISources/analogprefsC/include
analogprefs_INSTALL_PATH = /Library/PreferenceBundles
analogprefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/bundle.mk

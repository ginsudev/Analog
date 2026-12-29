#THEOS_PACKAGE_SCHEME=rootless

ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = SpringBoard
TARGET := iphone:clang:17.2:14.5

PACKAGE_VERSION = 2.0.2

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Analog

Analog_PRIVATE_FRAMEWORKS = MaterialKit SpringBoard SpringBoardFoundation
Analog_FILES = $(shell find Sources/Analog -name '*.swift') $(shell find Sources/AnalogC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
Analog_SWIFTFLAGS = -ISources/AnalogC/include
Analog_CFLAGS = -fobjc-arc -ISources/AnalogC/include

include $(THEOS_MAKE_PATH)/tweak.mk
SUBPROJECTS += analogprefs
include $(THEOS_MAKE_PATH)/aggregate.mk

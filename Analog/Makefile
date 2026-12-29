MODULES = shook

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = Analog

Analog_PRIVATE_FRAMEWORKS = SpringBoardFoundation CoverSheetKit BaseBoardUI MaterialKit
Analog_FILES = $(shell find Sources/Analog -name '*.swift')
Analog_FILES += $(shell find Sources/AnalogC -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
Analog_FILES += $(shell find Sources/AnalogLoader -name '*.m' -o -name '*.c' -o -name '*.mm' -o -name '*.cpp')
Analog_SWIFTFLAGS = -ISources/AnalogC/include
Analog_CFLAGS = -fobjc-arc -ISources/AnalogC/include -ISources/AnalogLoader/include

include $(THEOS_MAKE_PATH)/tweak.mk

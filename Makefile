ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = LineageSettings
LineageSettings_FILES = Tweak.x
LineageSettings_CFLAGS = -fobjc-arc
LineageSettings_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk

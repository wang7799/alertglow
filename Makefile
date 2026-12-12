DEBUG = 0
FINALPACKAGE = 1

ARCHS = arm64 arm64e

# Share the SDK and deployment targets with the PreferenceBundle.
include AxsAlertGlowBuild.mk
include $(THEOS)/makefiles/common.mk

TWEAK_NAME = AxsAlertGlow
AxsAlertGlow_FILES = $(wildcard Hooks/*.xm Sources/*.m)
AxsAlertGlow_CFLAGS = -fobjc-arc -I./Headers -I./Sources
AxsAlertGlow_FRAMEWORKS = UIKit Foundation CoreFoundation
AxsAlertGlow_LIBRARIES = substrate

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += AxsAlertGlowPrefs
include $(THEOS_MAKE_PATH)/aggregate.mk

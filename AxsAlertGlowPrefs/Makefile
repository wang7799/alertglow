include ../AxsAlertGlowBuild.mk
include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = AxsAlertGlowPrefs
AxsAlertGlowPrefs_FILES = $(wildcard *.m)
AxsAlertGlowPrefs_CFLAGS = -fobjc-arc -I../Sources
AxsAlertGlowPrefs_FRAMEWORKS = UIKit Foundation CoreFoundation
AxsAlertGlowPrefs_PRIVATE_FRAMEWORKS = Preferences
AxsAlertGlowPrefs_INSTALL_PATH = /Library/PreferenceBundles

include $(THEOS_MAKE_PATH)/bundle.mk

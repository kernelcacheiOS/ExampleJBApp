# Always replace ExampleJBApp with the name of your application wherever it is written.
export TARGET = iphone:clang:15.6:14.0
export ARCHS = arm64 arm64e
export SYSROOT = $(THEOS)/sdks/iPhoneOS15.6.sdk

INSTALL_TARGET_PROCESSES = ExampleJBApp

include $(THEOS)/makefiles/common.mk

APPLICATION_NAME = ExampleJBApp

ExampleJBApp_FILES = main.m XXAppDelegate.m XXRootViewController.m
ExampleJBApp_FRAMEWORKS = UIKit CoreGraphics
ExampleJBApp_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/application.mk

after-stage::
	@echo "Creating .tipa package..."
	$(ECHO_NOTHING)mkdir -p packages $(ECHO_END)
	$(ECHO_NOTHING)mkdir -p $(THEOS_STAGING_DIR)/Payload $(ECHO_END)
	$(ECHO_NOTHING)cp -rp $(THEOS_STAGING_DIR)/Applications/$(APPLICATION_NAME).app $(THEOS_STAGING_DIR)/Payload $(ECHO_END)
	$(ECHO_NOTHING)cd $(THEOS_STAGING_DIR); zip -qr $(APPLICATION_NAME).tipa Payload; cd -; $(ECHO_END)
	$(ECHO_NOTHING)mv $(THEOS_STAGING_DIR)/$(APPLICATION_NAME).tipa packages/ $(ECHO_END)

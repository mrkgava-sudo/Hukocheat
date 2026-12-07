TARGET := SAMIXMenu
SDK := $(shell xcrun --sdk iphoneos --show-sdk-path)
CLANG := xcrun --sdk iphoneos clang

.PHONY: all clean
all:
	mkdir -p build
	$(CLANG) -fobjc-arc -dynamiclib -arch arm64 -isysroot "$(SDK)" -miphoneos-version-min=15.0 -framework Foundation -framework UIKit -framework CoreGraphics -install_name @rpath/$(TARGET).dylib Sources/SAMIXMenu.m -o build/$(TARGET).dylib

clean:
	rm -rf build

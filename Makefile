.PHONY: help ios android clean delete_unecessary pub-get analyze

help:
	@echo "Available commands:"
	@echo "  make ios       Run Flutter app in release mode"
	@echo "  make android   Build release APK to ~/Desktop/open_earable.apk"
	@echo "  make clean     Remove generated/cache files"
	@echo "  make pub-get   Install Flutter dependencies"
	@echo "  make analyze   Run Flutter analyzer"

ios:
	./scripts/ios

android:
	./scripts/android

clean:
	./scripts/delete_unecessary

delete_unecessary: clean

pub-get:
	flutter pub get

analyze:
	flutter analyze

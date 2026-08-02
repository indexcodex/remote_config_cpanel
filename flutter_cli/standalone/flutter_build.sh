#!/bin/sh

read -r -p "Version: " version
read -r -p "Build: " build
read -r -p "Format [appbundle, ipa]: " platform

echo; read -r -p "Proceed with this release? (y/n): " proceed

# terminate script if proceed is not y
if [[ $proceed != "y" ]]; then
    tput setaf 1
    echo
    echo "Release has been cancelled."
    echo
    exit 1
fi

# Validate the version format using regex
if [[ ! $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    tput setaf 1
    echo
    echo "Invalid version format. Please use the format X.Y.Z (e.g., 1.0.0)."
    echo
    exit 1
fi

# Validate that the build number is numeric
if [[ ! $build =~ ^[0-9]+$ ]]; then
    tput setaf 1
    echo
    echo "Invalid build number. Please enter a numeric value."
    echo
    exit 1
fi

# Validate that the input is either "appbundle" or "ipa"
if [[ $platform != "appbundle" && $platform != "ipa" ]]; then
    tput setaf 1
    echo
    echo "Invalid format. Please enter either 'appbundle' or 'ipa'."
    echo
    exit 1
fi

tput setaf 2
echo
echo "Initializing Build.."
echo

# clean up the build
flutter clean
flutter pub get

# start the build
flutter build $platform --release --build-name="$version" --build-number="$build" --split-debug-info="build/_symbols"
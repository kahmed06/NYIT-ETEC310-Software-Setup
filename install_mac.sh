#!/bin/bash
RELEASE_BASE="https://github.com/kahmed06/NYIT-ETEC-Software-Setup/releases/download/v1.0"
ARCH=$(uname -m)

if [ "$ARCH" = "arm64" ]; then
    FILE="sdrpp_macos_arm.zip"
else
    FILE="sdrpp_macos_intel.zip"
fi

echo "Downloading $FILE for $ARCH..."
curl -L "$RELEASE_BASE/$FILE" -o /tmp/sdrpp.zip
unzip -o /tmp/sdrpp.zip -d /tmp/sdrpp_extract
rm -rf "/Applications/SDR++.app"
mv "/tmp/sdrpp_extract/SDR++.app" /Applications/
xattr -cr "/Applications/SDR++.app"
rm -rf /tmp/sdrpp.zip /tmp/sdrpp_extract

echo "Done! Launch SDR++ from your Applications folder."

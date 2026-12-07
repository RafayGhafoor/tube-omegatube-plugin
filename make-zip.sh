#!/bin/sh
# Pack the plugin: the JSON files at the root of the zip, images with them, nothing else.
set -e
cd "$(dirname "$0")"
rm -f plugin.zip
zip -q -r plugin.zip plugin.json strings.json theme.json cards.json rail.json home.json images \
    -x "*.DS_Store" -x "__MACOSX/*"
echo "plugin.zip: $(du -h plugin.zip | cut -f1), $(unzip -l plugin.zip | tail -1 | awk '{print $2}') files"

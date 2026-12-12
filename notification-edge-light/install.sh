#!/bin/sh
# Run as root on the phone from the directory with the files. The edge light itself is the
# Patchmanager patch (patch.json, unified_diff.patch); this adds its Settings page.
set -e
install -m 644 edge_light.json /usr/share/jolla-settings/entries/edge_light.json
mkdir -p /usr/share/jolla-settings/pages/edge_light
install -m 644 EdgeLightPage.qml /usr/share/jolla-settings/pages/edge_light/EdgeLightPage.qml
install -m 644 translations/sfos-edge-light-fi.qm translations/sfos-edge-light_eng_en.qm /usr/share/translations/
echo OK

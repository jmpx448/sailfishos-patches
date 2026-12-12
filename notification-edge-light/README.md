# Notifications: edge light

The screen edges light up while a notification preview (banner or pop-up) is shown. Notifications
that wake the display, such as messages and calls, show it on the lock screen as well. The frame
follows the screen's rounded corners and is drawn under the banner, so the text stays readable.

Settings → Look and feel → **Edge light** (in Finnish "Reunavalo"; the page texts are in Finnish
when the phone language is Finnish, otherwise in English):

- **Edge light** on or off
- **Effect:** pulse (the whole frame breathes), comet (a light runs round the edge with a fading
  tail), rainbow (the rainbow colours run round the frame) or rainbow comet
- **Colour:** the ambience's highlight colour or one of nine colours (not used by the rainbow effects)
- **Width:** 0.5–1.5 mm
- **Apps:** a switch for each app that has shown a notification; new apps have the edge light
- **Try the effect** shows a test notification with the current settings

Changes take effect from the next notification, without a restart. The settings are dconf keys
under `/desktop/lipstick-jolla-home/edge_light_*`.

Notifications that only update an earlier one quietly, without a banner, show no edge light.
Threesea, for example, updates a chat's notification quietly when the next message comes within
30 seconds.

## Files

- `patch.json`, `unified_diff.patch`: the Patchmanager patch (`NotificationPreview.qml` in the home
  screen); the frame and its effects are one `ShaderEffect`
- `EdgeLightPage.qml`, `edge_light.json`: the Settings page and entry
- `translations/`: the Settings entry's title (`.ts` sources; the `.qm` files are built from them with
  `lrelease-qt5 -idbased`)
- `install.sh`: installs the Settings page

## Installing

The RPM `sfos-edge-light` on the Releases page has the patch and the Settings page. After
installing it, enable "Notifications: edge light" in Settings → Patchmanager and let Patchmanager
restart the home screen.

By hand: install the patch (see the main README), enable it the same way, then as root
(`devel-su`), in a directory with these files:

```sh
sh install.sh
```

When changing the patch files of an applied patch, unapply it first and apply it again afterwards:
otherwise Patchmanager cannot take the old version off.

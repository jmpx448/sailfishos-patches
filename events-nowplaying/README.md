# Events view: now playing

Shows the song playing now at the top of the Events view, with the same player
controls as the lock screen (previous, play/pause, next, album art, app name).
Hidden when nothing is playing.

This is not a Patchmanager patch: Sailfish OS loads Events view widgets from
`/usr/share/lipstick/eventswidgets/*.json`, so the package only adds two files and
changes no system file. The widget uses `MprisPlayerControls` from Sailfish.Media,
the component the lock screen uses, so it works with any MPRIS player, including
Android apps such as Deezer.

Turn it on or off in Settings > Events view ("Now playing"). After installing, the
home screen has to restart before the widget shows up: `systemctl --user restart lipstick`
(closes open apps) or reboot.

Tested on Sailfish OS 5.2 (Jolla Phone) with Deezer: song, artist, album art and the
buttons work.

Files:
- `files/nowplaying.json` → `/usr/share/lipstick/eventswidgets/nowplaying.json`
- `files/NowPlayingWidget.qml` → `/usr/share/sfos-events-nowplaying/NowPlayingWidget.qml`

Package: `rpm/build-rpms.sh events-nowplaying` → `sfos-events-nowplaying`.

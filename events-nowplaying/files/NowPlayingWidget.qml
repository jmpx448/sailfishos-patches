// Events view widget: the song playing now, with the same controls as the lock screen.
// MprisPlayerControls (Sailfish.Media) is what the lock screen uses; it loads nothing when
// no player is running, so the widget takes no space then.
import QtQuick 2.6
import Sailfish.Silica 1.0
import Sailfish.Media 1.0

Item {
    width: parent ? parent.width : 0
    height: mpris.item && mpris.item.enabled !== false ? mpris.item.height : 0
    visible: height > 0

    MprisPlayerControls {
        id: mpris

        onItemChanged: {
            if (item) {
                // The lock screen centres a narrower panel; here it spans the view with the
                // same side margins as the other widgets.
                item.x = Theme.horizontalPageMargin
                item.width = Qt.binding(function() { return mpris.parent.width - 2 * Theme.horizontalPageMargin })
                item.buttonSize = Theme.iconSizeMedium
            }
        }
    }
}

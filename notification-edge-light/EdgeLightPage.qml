import QtQuick 2.6
import Sailfish.Silica 1.0
import Nemo.Configuration 1.0
import Nemo.Notifications 1.0

// Edge light settings. The home screen patch (NotificationPreview.qml) reads these dconf keys at
// each notification, so changes need no restart.
Page {
    id: page

    readonly property bool finnish: Qt.locale().name.indexOf("fi") === 0
    function tr(fi, en) { return finnish ? fi : en }

    readonly property var effects: ["pulse", "comet", "rainbow", "rainbow-comet"]
    readonly property var effectNames: [tr("Sykkivä", "Pulse"), tr("Komeetta", "Comet"),
                                        tr("Sateenkaari", "Rainbow"),
                                        tr("Sateenkaarikomeetta", "Rainbow comet")]
    // "" = the ambience's highlight colour.
    readonly property var colors: ["", "#40c040", "#3a8cff", "#00c8c8", "#ff3030", "#ff8c00",
                                   "#ffd700", "#c060ff", "#ff60b0", "#ffffff"]
    readonly property var colorNames: [tr("Ambiencen korostusväri", "Ambience highlight colour"),
                                       tr("Vihreä", "Green"), tr("Sininen", "Blue"),
                                       tr("Turkoosi", "Turquoise"), tr("Punainen", "Red"),
                                       tr("Oranssi", "Orange"), tr("Keltainen", "Yellow"),
                                       tr("Violetti", "Purple"), tr("Pinkki", "Pink"),
                                       tr("Valkoinen", "White")]

    function list(value) {
        try {
            var l = JSON.parse(value)
            return Array.isArray(l) ? l : []
        } catch (e) {
            return []
        }
    }

    // Without the page's own test notification.
    property var seenApps: list(seenConfig.value).filter(function(a) {
        return a !== "Reunavalo" && a !== "Edge light"
    }).sort(function(a, b) {
        return a.toLowerCase() < b.toLowerCase() ? -1 : 1
    })
    property var offApps: list(offConfig.value)

    function setApp(app, on) {
        var off = list(offConfig.value).filter(function(a) { return a !== app })
        if (!on) off.push(app)
        offConfig.value = JSON.stringify(off)
    }

    ConfigurationValue {
        id: enabledConfig
        key: "/desktop/lipstick-jolla-home/edge_light_enabled"
        defaultValue: true
    }
    ConfigurationValue {
        id: effectConfig
        key: "/desktop/lipstick-jolla-home/edge_light_effect"
        defaultValue: "pulse"
    }
    ConfigurationValue {
        id: widthConfig
        key: "/desktop/lipstick-jolla-home/edge_light_width"
        defaultValue: 0.7
    }
    ConfigurationValue {
        id: colorConfig
        key: "/desktop/lipstick-jolla-home/edge_light_color"
        defaultValue: ""
    }
    ConfigurationValue {
        id: seenConfig
        key: "/desktop/lipstick-jolla-home/edge_light_seen_apps"
        defaultValue: "[]"
    }
    ConfigurationValue {
        id: offConfig
        key: "/desktop/lipstick-jolla-home/edge_light_off_apps"
        defaultValue: "[]"
    }

    Notification {
        id: testNotification
        appName: page.tr("Reunavalo", "Edge light")
        appIcon: "icon-m-notifications"
        summary: page.tr("Reunavalon kokeilu", "Edge light test")
        body: page.effectNames[Math.max(0, page.effects.indexOf(effectConfig.value))]
        previewSummary: summary
        previewBody: body
        expireTimeout: 6000
        isTransient: true
    }

    SilicaFlickable {
        anchors.fill: parent
        contentHeight: column.height + Theme.paddingLarge

        Column {
            id: column
            width: parent.width

            PageHeader { title: page.tr("Reunavalo", "Edge light") }

            TextSwitch {
                text: page.tr("Reunavalo", "Edge light")
                description: page.tr("Näytön reunat valaistuvat, kun ilmoitus näytetään. Näytön sytyttävät ilmoitukset, kuten viestit ja puhelut, näyttävät sen myös lukitusnäytöllä.",
                                     "The screen edges light up while a notification is shown. Notifications that wake the display, such as messages and calls, show it on the lock screen as well.")
                checked: enabledConfig.value !== false
                automaticCheck: false
                onClicked: enabledConfig.value = !checked
            }

            ComboBox {
                enabled: enabledConfig.value !== false
                label: page.tr("Efekti", "Effect")
                currentIndex: Math.max(0, page.effects.indexOf(effectConfig.value))
                menu: ContextMenu {
                    Repeater {
                        model: page.effectNames
                        MenuItem { text: modelData }
                    }
                }
                onCurrentIndexChanged: {
                    if (page.effects[currentIndex] !== effectConfig.value) {
                        effectConfig.value = page.effects[currentIndex]
                    }
                }
            }

            ComboBox {
                id: colorBox
                readonly property bool rainbow: String(effectConfig.value).indexOf("rainbow") === 0
                enabled: enabledConfig.value !== false && !rainbow
                label: page.tr("Väri", "Colour")
                description: rainbow ? page.tr("Sateenkaariefektit käyttävät kaikkia värejä.",
                                               "The rainbow effects use all colours.") : ""
                currentIndex: Math.max(0, page.colors.indexOf(String(colorConfig.value)))
                rightMargin: Theme.horizontalPageMargin + Theme.iconSizeSmall + Theme.paddingMedium
                menu: ContextMenu {
                    Repeater {
                        model: page.colorNames
                        MenuItem {
                            text: modelData
                            color: down || highlighted ? Theme.highlightColor
                                                       : (index === 0 ? Theme.highlightColor : page.colors[index])
                        }
                    }
                }
                onCurrentIndexChanged: {
                    if (page.colors[currentIndex] !== String(colorConfig.value)) {
                        colorConfig.value = page.colors[currentIndex]
                    }
                }

                Rectangle {
                    anchors {
                        right: parent.right
                        rightMargin: Theme.horizontalPageMargin
                        verticalCenter: parent.verticalCenter
                    }
                    width: Theme.iconSizeSmall
                    height: width
                    radius: width / 2
                    opacity: colorBox.enabled ? 1.0 : Theme.opacityLow
                    color: colorBox.currentIndex > 0 ? page.colors[colorBox.currentIndex]
                                                     : Theme.highlightColor
                }
            }

            Slider {
                width: parent.width
                enabled: enabledConfig.value !== false
                label: page.tr("Paksuus", "Width")
                minimumValue: 0.5
                maximumValue: 1.5
                stepSize: 0.1
                value: Number(widthConfig.value) || 0.7
                valueText: value.toLocaleString(Qt.locale(), "f", 1) + " mm"
                onDownChanged: if (!down) widthConfig.value = Math.round(value * 10) / 10
            }

            Button {
                anchors.horizontalCenter: parent.horizontalCenter
                enabled: enabledConfig.value !== false
                text: page.tr("Kokeile efektiä", "Try the effect")
                onClicked: testNotification.publish()
            }

            Item { width: 1; height: Theme.paddingLarge }

            SectionHeader { text: page.tr("Sovellukset", "Apps") }

            Label {
                x: Theme.horizontalPageMargin
                width: parent.width - 2 * Theme.horizontalPageMargin
                wrapMode: Text.Wrap
                font.pixelSize: Theme.fontSizeSmall
                color: Theme.secondaryHighlightColor
                text: page.seenApps.length > 0
                      ? page.tr("Sovellus tulee listaan, kun se on näyttänyt ilmoituksen. Uusilla sovelluksilla reunavalo on käytössä.",
                                "An app is listed once it has shown a notification. New apps have the edge light.")
                      : page.tr("Mikään sovellus ei ole vielä näyttänyt ilmoitusta. Sovellus tulee listaan ensimmäisen ilmoituksensa jälkeen.",
                                "No app has shown a notification yet. An app is listed after its first notification.")
            }

            Repeater {
                model: page.seenApps
                TextSwitch {
                    enabled: enabledConfig.value !== false
                    text: modelData
                    checked: page.offApps.indexOf(modelData) < 0
                    automaticCheck: false
                    onClicked: page.setApp(modelData, !checked)
                }
            }

        }
    }
}

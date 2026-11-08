import QtQuick
import QtQuick.Layouts
import Quickshell

import "../config"
import "../services"


Item {
    id: root


    signal closed()


    // ── Content ────────────────────────────────────────────────

    property var notification: NotificationService.c_Notification
    property int urgency: Number(notification.urgency)            // 0 = low, 1 = normal, 2 = critical

    // ── Limits (letters) ───────────────────────────────────────
    readonly property int maxAppChars: 15
    readonly property int maxTitleChars: 45
    readonly property int maxTotalChars: 120   //total(appName, title, msg) 

    // ── Size (height is fixed, never grows) ────────────────────
    property int popupHeight: 45
    property int maxPopupWidth: 1000

    // ── Helpers ────────────────────────────────────────────────
    // collapse newlines / tabs / double spaces so everything stays on one line
    function clean(s) {
        if (s === undefined || s === null) return ""
        return String(s).replace(/\s+/g, " ").replace(/^\s+|\s+$/g, "")
    }

    // cut to n characters (the "…" counts inside n)
    function clip(s, n) {
        if (n <= 0) return ""
        if (s.length <= n) return s
        return s.slice(0, n - 1).replace(/\s+$/, "") + "…"
    }

    readonly property string shownApp: clip(clean(notification.appName), maxAppChars)
    readonly property string shownTitle: clip(clean(notification.summary), maxTitleChars)
    // message gets whatever is left of the 120 budget
    readonly property string shownMsg: clip(clean(notification.body), Math.max(0, maxTotalChars - shownApp.length - shownTitle.length))

    readonly property color accentColor: urgency === 2 ? Colors.notificationCriticalColor : Colors.active

    implicitHeight: popupHeight
    implicitWidth: Math.min(maxPopupWidth, row.implicitWidth + 28)

    Rectangle {
        id: notificationBackground
        anchors.fill: parent
        radius: height / 6

        color: "Transparent"

        border.width: 1
        border.color: hover.hovered ? Colors.notificationBorderHoverColor : Qt.rgba(root.accentColor.r, root.accentColor.g, root.accentColor.b, 0.35)

        Behavior on border.color { ColorAnimation { duration: 150 } }
        Behavior on scale { NumberAnimation { duration: 150 } }

        scale: hover.hovered ? 0.9 : 1.0

        HoverHandler { id: hover }

        Behavior on implicitWidth { NumberAnimation { duration: 200 } }

        RowLayout {
            id: row
            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 16
            spacing: 10

            // app name
            Rectangle {
                id: badge
                Layout.alignment: Qt.AlignVCenter
                implicitHeight: root.popupHeight - 14
                implicitWidth: appText.implicitWidth + 18
                radius: height / 2
                color: root.accentColor

                Text {
                    id: appText
                    anchors.centerIn: parent
                    text: root.shownApp
                    textFormat: Text.PlainText
                    color: Colors.background
                    font.pixelSize: 12
                    font.weight: Font.DemiBold
                }
            }

            // title
            Text {
                Layout.alignment: Qt.AlignVCenter
                visible: root.shownTitle.length > 0
                text: root.shownTitle
                textFormat: Text.PlainText
                color: Colors.notificationTitleColor
                font.pixelSize: 13
                font.weight: Font.DemiBold
                elide: Text.ElideRight
                maximumLineCount: 1
            }

            Rectangle {
                Layout.alignment: Qt.AlignVCenter
                visible: root.shownTitle.length > 0 && root.shownMsg.length > 0
                implicitWidth: 1
                implicitHeight: 14
                color: Qt.rgba(Colors.secondary.r, Colors.secondary.g, Colors.secondary.b, 0.45)
            }

            Text {
                Layout.alignment: Qt.AlignVCenter
                Layout.fillWidth: true
                visible: root.shownMsg.length > 0
                text: root.shownMsg
                textFormat: Text.PlainText
                color: Colors.notificationBodyColor
                font.pixelSize: 13
                elide: Text.ElideRight
                maximumLineCount: 1
            }
        }


        MouseArea {
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                NotificationService.activateNotification(root.notification)
                root.closed()
            }
            onEntered:{
                NotificationService.stopTimer()
            }
            onExited: {
                NotificationService.startTimer()
            }
        }
    }
}

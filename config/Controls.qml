pragma Singleton
import QtQuick
import Quickshell
import QtCore

Singleton {
    id:root

    Settings {
        id: controls
        property bool s_layer: false
        property bool s_Widgets: false
        property bool s_Dnd: false
        property bool s_rrectStyle: false
    }
    property list<var> allowedWindows: []  

    property alias multiLayer: controls.s_layer
    property alias showWidgets: controls.s_Widgets
    property alias dnd: controls.s_Dnd
    property alias rrectStyle: controls.s_rrectStyle
}
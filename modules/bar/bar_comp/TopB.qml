import QtQuick
import QtQuick.Layouts
import Quickshell.Io

import QtQuick.Effects
import "../../../services"
import "../../../config"
import "../../../components"

Item {
    id: root

    implicitWidth: root.wid
    implicitHeight: topMid.height

    required property int rad
    property bool rrectEnabled:false
    property int hei: 40
    property int wid: 240

    Rectangle {
        id: topMid

        width: root.wid 
        height: root.hei

        bottomRightRadius:root.rrectEnabled? 0 : root.rad
        bottomLeftRadius: root.rrectEnabled? 0 : root.rad
        color: Colors.barBorderColor

        Behavior on bottomRightRadius {
            NumberAnimation {
                duration: 280
                easing.type: Easing.InOutQuad
            }
        }
        Behavior on bottomLeftRadius {
            NumberAnimation {
                duration: 280
                easing.type: Easing.InOutQuad
            }
        }

        

        // Content
        Item {
            anchors.fill: parent

            Weather {
                anchors.verticalCenter: parent.verticalCenter
                anchors.left: parent.left
                anchors.leftMargin: top_main_pop.show ? 105 : 20 
                primaryColor: top_main_pop.show ? Colors.active : Colors.weatherPrimaryTextColor
                width: 200
                height:root.hei

                Behavior on anchors.leftMargin {
                    NumberAnimation {
                        duration: 280
                        easing.type: Easing.InCirc
                    }
                }

            }


            Text {
                id: txt

                anchors.centerIn: parent
                text: TimeServices.hour + ":" + TimeServices.minute
                opacity: !top_main_pop.show ? 1 : 0
                color: Colors.powerBarTextColor
                font {
                    family: "Quicksand"
                    letterSpacing: 0
                    pixelSize: 20
                    weight: Font.Bold
                }
                Behavior on opacity {
                    NumberAnimation {
                        duration: 280
                    }
                }
            }

            Cava {
                anchors.verticalCenter: parent.verticalCenter
                anchors.right: parent.right
                anchors.rightMargin: top_main_pop.show ? 105 : 20

                height: 32
                width: 250

                radius: root.rad
                

                Behavior on anchors.rightMargin {
                    NumberAnimation {
                        duration: 280
                        easing.type: Easing.InCirc
                    }
                }
            }
        }
    }

    // Shadow
    MultiEffect {
        anchors.fill: topMid

        opacity: Colors.topBarShadowOpacity
        shadowColor: Colors.topBarShadowColor

        source: topMid

        shadowEnabled: true
        shadowBlur: 0.6
        shadowScale: 1.003

        shadowVerticalOffset: 3
        shadowHorizontalOffset: 0
    }

    // Main popup
    Pop8 {
        id: top_main_pop

        show: false
        anchorTop: true

        rad: root.rad
        a_popWAni: true
        // s_popAniPer:15

        file: "../modules/overview/Overview.qml"

        IpcHandler {
            target: "main"

            function toggle() {
                top_main_pop.show = !top_main_pop.show
            }
        }
    }
}

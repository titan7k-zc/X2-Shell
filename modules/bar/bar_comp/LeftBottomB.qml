import QtQuick
import QtQuick.Shapes
import QtQuick.Effects
import Quickshell.Io

import "../../../config"
import "../../../components"
import "../../taskbar"


Item {
    id: root
    implicitWidth: wid
    implicitHeight: hei 
    required property int rad
    required property int se
    property int hei: 40
    property int wid: 640
    property bool rrectEnabled:false


    Rectangle {
        id: leftB
        anchors.left: parent.left
        anchors.bottom: parent.bottom
        width: root.wid
        height: root.hei + root.rad
        color: Colors.barBackgroundColor
        Rectangle {
            anchors.left: parent.left
            anchors.bottom: parent.bottom
            width: root.wid
            height: root.hei
            topRightRadius: root.rad
            color: Colors.barBorderFallbackColor

            Rectangle{
                anchors.fill: parent
                topRightRadius: root.rrectEnabled? 0 : root.rad
                bottomLeftRadius: root.se
                color: Colors.barBorderColor
                Behavior on topRightRadius {
                    NumberAnimation {
                        duration: 280
                        easing.type: Easing.InOutQuad
                    }
                }
                Taskbar {
                    id:tb
                    maxWidth:root.wid-40
                    height:root.hei
                    anchors.centerIn: parent
                }
            }   
   
        }
    }

    MultiEffect {
        opacity: Colors.leftBottomBarShadowOpacity
        shadowColor: Colors.leftBottomBarShadowColor
        anchors.fill: leftB
        source: leftB

        shadowEnabled: true
        shadowBlur: 0.6
        shadowScale: 1
        shadowVerticalOffset:-3
        shadowHorizontalOffset:2
        
    }

    Pop8{
        id:buttom_al_pop
        show:false
        anchorLeft:true
        anchorBottom:true

        rad:root.rad
        
        file:"../modules/applauncher/AppLauncher.qml"

        
        IpcHandler {
            target: "app"
            function toggle() {
                buttom_al_pop.show=!buttom_al_pop.show;
            }

        }
    }



}

import Quickshell
import QtQuick
import QtQuick.Layouts
import "../../theme"

Rectangle {
    id: powerMenuButton
    radius: 13
    implicitWidth: powerButtonIcon.implicitWidth + 16
    implicitHeight: 21
    color: Colors.surfaceContainer
    Text {
        id: powerButtonIcon
        anchors.centerIn: parent
        text: "⏻"
        color: Colors.primary
    }
    MouseArea {
        id: powerArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: powerPopUp.visible = !powerPopUp.visible
    }
    PopupWindow {
        id: powerPopUp
        visible: false
        implicitWidth: 180
        implicitHeight: 120
        color: "transparent"
        anchor.item: powerMenuButton
        anchor.edges: Edges.Bottom
        anchor.gravity: Edges.Bottom
        Rectangle {
            anchors.fill: parent
            radius: 8
            color: Colors.surfaceContainer
            border.color: Colors.primary
            border.width: 1
            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 8
                spacing: 4

                Rectangle {
                    id: suspendButton
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 4
                    color: suspendArea.containsMouse ? "#313244" : Colors.surfaceContainer

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        anchors.leftMargin: 8
                        text: "Suspend"
                        color: Colors.primary
                    }
                    MouseArea {
                        id: suspendArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            powerPopUp.visible = false;
                            Quickshell.execDetached(["systemctl", "suspend"]);
                        }
                    }
                }
                Rectangle {
                    id: shutdownButton
                    Layout.fillWidth: true
                    Layout.fillHeight: true
                    radius: 4
                    color: shutDownArea.containsMouse ? "#313244" : Colors.surfaceContainer

                    Text {
                        anchors.verticalCenter: parent.verticalCenter
                        anchors.left: parent.left
                        text: "Shutdown"
                        color: Colors.primary
                    }
                    MouseArea {
                        id: shutDownArea
                        anchors.fill: parent
                        hoverEnabled: true
                        onClicked: {
                            Quickshell.execDetached(["poweroff"]);
                        }
                    }
                }
            }
        }
    }
}

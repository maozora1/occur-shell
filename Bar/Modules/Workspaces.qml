import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import qs
import qs.services

Rectangle {
    implicitHeight: 36
    implicitWidth: wsLayout.implicitWidth + 25
    color: Colors.md3.background
    radius: 200

    RowLayout {
        id: wsLayout
        implicitWidth: 300
        anchors.centerIn: parent
        spacing: 5

        Repeater {
            model: NiriService.niri.workspaces

            Rectangle {
                required property var model

                radius: 100
                color: model.isFocused ? Colors.md3.primary : Colors.md3.on_secondary

                implicitHeight: 20
                implicitWidth: model.isFocused ? 45 : 22

                Behavior on implicitWidth {
                    NumberAnimation {
                        duration: 300
                        easing.type: Easing.OutQuad
                    }
                }

                Behavior on color {
                    ColorAnimation {
                        duration: 150
                    }
                }

                Behavior on radius {
                    SpringAnimation {
                        spring: 2
                        damping: 0.5
                    }
                }

                Behavior on opacity {
                    NumberAnimation {
                        duration: 250
                        easing.type: Easing.OutCubic
                    }
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: {
                        parent.opacity = 0.5;
                    }
                    onExited: parent.opacity = 1
                    onClicked: {
                        NiriService.niri.focusWorkspaceById(model.id);
                    }
                }
            }
        }
    }
}

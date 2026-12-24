import Quickshell.Io
import QtQuick
import QtQuick.Layouts
import qs
import qs.services

Rectangle {
    implicitHeight: 38
    implicitWidth: wsLayout.implicitWidth + 25
    color: "transparent"

    RowLayout {
        id: wsLayout
        implicitWidth: 300
        anchors.centerIn: parent
        spacing: 7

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

                Process {
                    id: sfxHoverProc
                    command: ["sh", "-c", "sleep 0.05 && paplay ~/.config/quickshell/chromeshell/reuseable/TW_SIP_Calm.ogg && sleep 0.2"]
                }

                Process {
                    id: sfxClickProc
                    command: ["sh", "-c", "paplay ~/.config/quickshell/chromeshell/reuseable/TW_SIP_Fun.ogg"]
                }

                MouseArea {
                    anchors.fill: parent
                    hoverEnabled: true
                    cursorShape: Qt.PointingHandCursor
                    onEntered: {
                        parent.opacity = 0.8;
                        sfxHoverProc.running = true;
                    }
                    onExited: parent.opacity = 1
                    onClicked: {
                        sfxClickProc.running = true;
                        NiriService.niri.focusWorkspaceById(model.id);
                    }
                }
            }
        }
    }
}

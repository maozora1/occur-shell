pragma ComponentBehavior: Bound

import Quickshell
import Quickshell.Services.SystemTray
import QtQuick
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects
import qs

Rectangle {
    id: root
    implicitHeight: 36
    implicitWidth: rlTray.implicitWidth + rlTray.anchors.leftMargin + rlTray.anchors.rightMargin

    visible: trayRepeater.count > 0

    radius: 200

    color: Colors.md3.background

    RowLayout {
        id: rlTray
        anchors.fill: parent
        anchors.leftMargin: 10
        anchors.rightMargin: 10
        spacing: 6

        Repeater {
            id: trayRepeater
            model: SystemTray.items

            delegate: Item {
                id: trayItem
                required property var modelData

                implicitWidth: 20
                implicitHeight: 20

                QsMenuAnchor {
                    id: trayMenu
                    menu: trayItem.modelData.menu
                    anchor.item: trayItem
                    anchor.rect: Qt.rect(0, trayItem.height + 6, trayItem.width, trayItem.height)
                }

                Image {
                    id: trayItemIcon
                    anchors.centerIn: parent
                    source: trayItem.modelData.icon
                    width: 20
                    height: 20
                    sourceSize.width: 20
                    sourceSize.height: 20
                    fillMode: Image.PreserveAspectFit
                }

                DropShadow {
                    anchors.fill: trayItemIcon
                    horizontalOffset: 2
                    verticalOffset: 2
                    radius: 8.0
                    color: Colors.md3.shadow
                    source: trayItemIcon
                }

                MouseArea {
                    anchors.fill: parent
                    acceptedButtons: Qt.RightButton | Qt.LeftButton | Qt.MiddleButton

                    onClicked: mouse => {
                        if (mouse.button === Qt.RightButton && trayItem.modelData.hasMenu) {
                            trayMenu.open();
                        } else if (mouse.button === Qt.LeftButton && !trayItem.modelData.onlyMenu) {
                            trayItem.modelData.activate();
                            console.log(trayItem.modelData.title);
                        } else if (mouse.button === Qt.MiddleButton) {
                            trayItem.modelData.secondaryActivate();
                        }
                    }
                }
            }
        }
    }
}

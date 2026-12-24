import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import qs
import qs.services
import "Modules" as Modules

Item {
    id: root

    PanelWindow {
        id: bar
        WlrLayershell.layer: NiriService.niri.overview.isOpen ? WlrLayer.Bottom : WlrLayer.Top
        anchors {
            top: true
            right: true
            left: true
        }
        margins {
            top: 5
            left: 15
            right: 15
        }

        implicitHeight: 43
        color: 'transparent'

        ClippingRectangle {
            anchors.fill: parent
            color: Qt.darker(Colors.md3.background, 1.4)
            radius: 13

            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 3
                anchors.rightMargin: 3
                spacing: 3

                // Left
                Modules.CenterButton {}
                Modules.Workspaces {}
                Item {
                    Layout.fillWidth: true
                }
                // Center
                Modules.Clock {}
                Item {
                    Layout.fillWidth: true
                }
                // Right
                Modules.Cpu {}
                Modules.Tray {}
                Modules.Volume {}
                Modules.Network {}
                Modules.BluetoothButton {}
            }
        }
    }
}

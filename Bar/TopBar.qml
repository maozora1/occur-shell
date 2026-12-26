import Quickshell
import Quickshell.Wayland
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
        implicitHeight: 43
        color: Qt.darker(Colors.md3.surface_container_lowest, 1.07)

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 8
            anchors.rightMargin: 8
            anchors.bottomMargin: 1
            spacing: 8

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
            Modules.Tray {}
            Modules.Cpu {}
            Modules.Volume {}
            Modules.Network {}
            Modules.BluetoothButton {}
        }
        Corners {}
    }
}

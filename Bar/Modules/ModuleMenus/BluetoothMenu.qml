import Quickshell
import Quickshell.Bluetooth
import Quickshell.Io
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts
import qs

PanelWindow {
    id: root
    implicitWidth: 400
    implicitHeight: 500
    anchors {
        top: true
        right: true
    }

    color: "transparent"

    property bool bluetoothOpen: false

    visible: bluetoothOpen

    IpcHandler {
        target: "bluetoothMenu"
        function toggle(): void {
            root.bluetoothOpen = !root.bluetoothOpen;
        }
        function show(): void {
            root.bluetoothOpen = true;
        }
        function hide(): void {
            root.bluetoothOpen = false;
        }
    }

    Rectangle {
        id: main
        anchors.fill: parent
        color: Colors.md3.surface_container_lowest
        bottomLeftRadius: 20

        ColumnLayout {
            id: deviceLayout
            anchors.fill: parent

            Repeater {
                model: Bluetooth?.defaultAdapter?.devices

                delegate: Item {
                    required property var modelData

                    RowLayout {

                        Text {
                            visible: modelData.connected || modelData.deviceName === ""
                            text: modelData.deviceName + ", " + modelData.battery * 100 + "%"
                            color: Colors.md3.primary
                            font.family: "Google Sans"
                            font.pixelSize: 16
                            font.weight: 500
                        }

                        IconImage {
                            visible: modelData.connected
                            source: Quickshell.iconPath(`${modelData.icon}.svg`)
                            implicitWidth: 20
                            implicitHeight: 20
                        }
                    }
                }
            }
        }

        // Text {
        //     text: Bluetooth?.devices?.deviceName
        //     color: Colors.md3.on_surface
        // }
    }
}

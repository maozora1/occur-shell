import Quickshell
import Quickshell.Io
import QtQuick

PanelWindow {
    id: root
    implicitWidth: 500
    implicitHeight: 500
    anchors {
        top: true
        right: true
    }

    property bool bluetoothOpen: false

    visible: bluetoothOpen

    IpcHandler {
        target: "bluetooth"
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

    Text {
        text: "Hello World"
    }
}

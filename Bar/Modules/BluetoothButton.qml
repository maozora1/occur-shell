import Quickshell.Io
import Quickshell.Bluetooth
import QtQuick
import qs

Rectangle {
    id: root
    implicitHeight: 38
    implicitWidth: 40
    color: Colors.md3.background
    radius: 12
    visible: !Bluetooth?.defaultAdapter?.blocked ? true : false

    Behavior on color { ColorAnimation { duration: 50 } }

    Text {
	anchors.centerIn: parent
	text: Bluetooth?.defaultAdapter?.enabled ? "󰂯" : "󰂲"
	font.pixelSize: 20
	color: Bluetooth?.defaultAdapter?.enabled ? Colors.md3.primary : Colors.md3.error

	Behavior on color { ColorAnimation { duration: 150 } }
    }

    Process { id: btOffProc ; command: ["sh", "-c", "bluetoothctl power off"] }
    Process { id: btOnProc ; command: ["sh", "-c", "bluetoothctl power on"] }

    MouseArea {
	anchors.fill: parent
	acceptedButtons: Qt.MiddleButton | Qt.LeftButton
	hoverEnabled: true
	onEntered: {
	    parent.color = Qt.lighter(Colors.md3.background, 1.4)
	}
	onExited: {
	    parent.color = Colors.md3.background
	}
	onClicked: mouse => {
	    if (mouse.button === Qt.MiddleButton) {
		!Bluetooth?.defaultAdapter?.enabled ? btOnProc.running = true : btOffProc.running = true
	    }
	}
    }
}

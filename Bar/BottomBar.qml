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
	WlrLayershell.layer:  NiriService.niri.overview.isOpen ? WlrLayer.Bottom : WlrLayer.Top
        id: bar
        anchors { bottom: true; right:true; left:true; }
        implicitHeight: 43
        color: Qt.darker(Colors.md3.background, 1.5)
	

        RowLayout {
            anchors.fill: parent
            anchors.leftMargin: 5
            anchors.rightMargin: 5
	    anchors.topMargin: 3
            spacing: 8

            // Left
	    Modules.CenterButton{}
            Modules.Workspaces {}
	    Modules.Window {}
            Modules.Clock {} 
            //Item { Layout.preferredWidth: 595 }  
            // Center        
            Item { Layout.fillWidth: true } 
            // Right
	    Modules.Memory {}
	    Modules.Tray {}
            Modules.Volume {}
            Modules.Network {}
	    Modules.BluetoothButton{}
        } 
    CornersBottom{}
    }
}

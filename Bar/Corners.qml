import Quickshell
import Quickshell.Wayland
import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes 1.12
import qs
import qs.services

PanelWindow {
    id: root
    property color mainColor: Qt.darker(Colors.md3.surface_container_lowest, 1.07)


    anchors {
	top:true
        right:true
        left:true
    }
    margins {
	top: 43
    }
    WlrLayershell.layer:  NiriService.niri.overview.isOpen ? WlrLayer.Bottom : WlrLayer.Top
    implicitHeight: 23
    color: "transparent"
    exclusionMode :  ExclusionMode.Ignore
    
    RowLayout {
	anchors.fill: parent

	Shape {
	    implicitWidth: 20
	    implicitHeight: 15
	    ShapePath {
		capStyle: ShapePath.RoundCap
		startX: 0; startY: 0
		strokeWidth: 0
		fillColor: root.mainColor
		PathLine { x: 24; y: 0 }

		PathQuad {
		    x: 0
		    y: 24
		    controlX: 6
		    controlY: 6
		}

		PathLine { x: 0; y: 0 }
	    }
	}

        Item { Layout.fillWidth: true } 

	Shape {
	    implicitWidth: 20
	    implicitHeight: 15

	    ShapePath {
		capStyle: ShapePath.RoundCap
		startX: 0; startY: 0
		strokeWidth: 0
		fillColor: root.mainColor
		PathLine { x: 0; y: 0 }

		PathQuad {
		    x: 24
		    y: 24
		    controlX: 23
		    controlY: 6
		}

		PathLine { x: 24; y: 0 }
	    }
	}
    }
}

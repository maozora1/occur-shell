import Quickshell
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import qs

FloatingWindow {
    color: Colors.md3.background	
    title: "Occur Settings"

    Rectangle {
	anchors.left: parent.left
	anchors.verticalCenter: parent.verticalCenter
	anchors.leftMargin: 10
	implicitWidth: 400
	implicitHeight: parent.height - 20
	color: Qt.darker(Colors.md3.background, 1.4)
	radius: 20
	id: leftNavigator

	ScrollView {
	    anchors.fill: parent
	    anchors.margins: 5
	    width: parent.width
	    height: parent.height

	    ColumnLayout {
		anchors.fill: parent

		Rectangle {
		    implicitWidth: leftNavigator.implicitWidth - 50
		    implicitHeight: 100
		    Layout.alignment: Qt.AlignHCenter
		}

		Rectangle {
		    implicitWidth: leftNavigator.implicitWidth - 50
		    implicitHeight: 100
		    Layout.alignment: Qt.AlignHCenter
		}

		Rectangle {
		    implicitWidth: leftNavigator.implicitWidth - 50
		    implicitHeight: 100
		    Layout.alignment: Qt.AlignHCenter
		}
	    }
	}
    }
}

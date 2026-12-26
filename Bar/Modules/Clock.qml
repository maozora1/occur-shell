import QtQuick
import QtQuick.Layouts
import qs
import qs.services

Rectangle {
    id: root
    implicitHeight: 36
    implicitWidth: 30 + layout.width
    radius: 200
    color: Colors.md3.background

    Behavior on opacity {
        NumberAnimation {
            duration: 300
            easing.type: Easing.OutQuad
        }
    }

    RowLayout {
        id: layout
        anchors.centerIn: parent

        Text {
            id: time
            color: Colors.md3.tertiary
            text: TimeService.time24
            font {
                family: "Google Sans"
                letterSpacing: 0
                pixelSize: 14
                weight: 500
            }
        }

        Text {
            color: Colors.md3.outline
            text: '|'
        }

        Text {
            id: date
            color: Colors.md3.tertiary
            text: TimeService.date
            font {
                family: "Google Sans"
                letterSpacing: 0
                pixelSize: 14
                weight: 500
            }
        }
    }

    MouseArea {
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onEntered: {
            root.opacity = 0.75;
        }

        onExited: {
            root.opacity = 1.00;
        }
    }
}

pragma Singleton

import QtQuick
import Niri

Item {
    readonly property alias niri: niri

    Niri {
        id: niri
        Component.onCompleted: connect()

        onConnected: console.log("Connected to niri")
        onErrorOccurred: function(error) {
            console.error("Connection error:", error)
        }
    } 
}

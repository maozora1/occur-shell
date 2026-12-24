pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root
    readonly property string time24: Qt.formatDateTime(clock.date, "hh:mm")
    readonly property string time12: Qt.formatDateTime(clock.date, "h:mm AP")
    readonly property string dateLong: Qt.formatDateTime(clock.date, "dddd, MMMM d")
    readonly property string dateLonger: Qt.formatDateTime(clock.date, "dddd, MMMM d, yyyy")
    readonly property string date: Qt.formatDateTime(clock.date, "MMM d")

    SystemClock {
	id: clock
	precision: SystemClock.Minutes
    }
}

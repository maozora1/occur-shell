//@ pragma UseQApplication

import Quickshell
import QtQuick
import Quickshell.Io
import "Widgets" as Widgets
import "OSD" as OSD
import "Menu" as Menu
import "Bar" as Bar
import "Bar/Modules" as Modules
import "Bar/Modules/ModuleMenus" as ModuleMenu

ShellRoot {
    ModuleMenu.BluetoothMenu {}
    Menu.MainPanel {}
    Widgets.ClockWidget {}
    Widgets.Visualizer {}
    OSD.CapsOSD {}
    Modules.CpuFull {}

    Bar.TopBar {}

    IpcHandler {
        target: "qs"
        function reload() {
            Quickshell.reload(true);
        }
    }
}

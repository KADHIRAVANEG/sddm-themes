// Theme-owned composition. Shared components provide behavior only.
import QtQuick 2.15
import "components" as Common

Common.CompactGreeter {
    id: design
    passwordField: form.passwordField
    Item {
        id: stage
        width: design.width / design.unit
        height: design.height / design.unit
        scale: design.unit
        transformOrigin: Item.TopLeft
        Rectangle { x: 120; y: 18; width: 600; height: 174; color: "#e5103543"; radius: 16; border.color: "#7fb3c1"; border.width: 2; }
        Text { x: 145; y: 35; text: "Ocean collection"; color: "#cce8ef"; font.family: "serif"; font.pixelSize: 23; objectName: "greeterTitle"; }
        Text { x: 145; y: 69; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 30; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: 145; y: 130; width: 550; controller: design.controller; accent: design.accent; foreground: "#d7edf1"; surface: "#1c4351"; cornerRadius: 12; horizontal: true; underline: true; fontFamily: "sans-serif" }

    }
}

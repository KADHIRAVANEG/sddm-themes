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
        Rectangle { x: 20; y: 14; width: 720; height: 135; color: "#ef111e0a"; radius: 0; border.color: "#8ca75b"; border.width: 3; }
        Text { x: 40; y: 27; text: "PIXEL GAMING"; color: design.foreground; font.family: "monospace"; font.pixelSize: 28; objectName: "greeterTitle"; }
        Text { x: 570; y: 27; text: design.clockText; color: design.foreground; font.family: "monospace"; font.pixelSize: 32; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: 40; y: 88; width: 680; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: "#172510"; cornerRadius: 0; horizontal: true; underline: false; fontFamily: "monospace" }

    }
}

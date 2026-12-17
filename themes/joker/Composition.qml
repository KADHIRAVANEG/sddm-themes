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
        Rectangle { x: stage.width-335; y: 0; width: 335; height: stage.height; color: "#ed070707"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-305; y: 100; text: "Why so serious?"; color: "#eeeeee"; font.family: "serif"; font.pixelSize: 27;  }
        Text { x: stage.width-305; y: 150; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 68; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-305; y: 270; width: 275; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-305; y: 470; width: 120; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

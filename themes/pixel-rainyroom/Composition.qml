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
        Rectangle { x: 24; y: 180; width: 330; height: 280; color: "#ed1b2c37"; radius: 20; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 32; y: 70; text: "Stay a little longer."; color: "#e0edf0"; font.family: design.fontFamily; font.pixelSize: 31;  }
        Text { x: 48; y: 200; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 38; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 48; y: 268; width: 282; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 12; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: 48; y: 250; width: 120; height: 2; color: "#7495a5"; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

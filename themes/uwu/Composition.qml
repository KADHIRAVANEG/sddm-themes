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
        Text { objectName: "greeterTitle"; x: stage.width-330; y: 60; text: "Beyond\nthe veil"; color: "#e4edf5"; font.family: "serif"; font.pixelSize: 50;  }
        Rectangle { x: stage.width-350; y: 245; width: 320; height: 225; color: "#e5212935"; radius: 28; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: stage.width-326; y: 272; width: 272; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 12; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { x: 32; y: 70; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 60; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: stage.width-377; y: 35; width: 345; height: 345; color: "transparent"; radius: 999; border.color: "#647687"; border.width: 1;  }
    }
}

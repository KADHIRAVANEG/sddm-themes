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
        Rectangle { x: stage.width-315; y: 0; width: 315; height: stage.height; color: "#f4f2f2ed"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-280; y: 65; text: "富士"; color: "#283c43"; font.family: "serif"; font.pixelSize: 72;  }
        Text { x: stage.width-280; y: 175; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 40; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-280; y: 270; width: 245; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { x: 35; y: 55; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 24; objectName: "greeterTitle";  }
    }
}

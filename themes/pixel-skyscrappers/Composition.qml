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
        Text { objectName: "greeterTitle"; x: stage.width-380; y: 90; text: "Above\nthe city"; color: "#e5eafb"; font.family: "monospace"; font.pixelSize: 52;  }
        Rectangle { x: 24; y: stage.height-235; width: stage.width-48; height: 116; color: "#ef181e31"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 46; y: stage.height-225; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 30; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 46; y: stage.height-180; width: stage.width-92; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: true; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: 24; y: stage.height-235; width: stage.width-48; height: 3; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

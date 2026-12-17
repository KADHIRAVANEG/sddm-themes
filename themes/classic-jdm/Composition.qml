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
        Rectangle { x: 0; y: stage.height-245; width: stage.width; height: 132; color: "#ed121212"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 30; y: stage.height-235; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 52; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Text { x: 230; y: stage.height-225; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 24; objectName: "greeterTitle";  }
        Rectangle { x: 30; y: stage.height-168; width: stage.width-60; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: 30; y: stage.height-150; width: stage.width-60; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: true; underline: false; fontFamily: "sans-serif" }
    }
}

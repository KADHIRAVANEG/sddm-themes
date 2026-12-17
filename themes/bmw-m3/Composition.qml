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
        Text { x: 30; y: 40; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 28; objectName: "greeterTitle";  }
        Text { x: stage.width-200; y: 35; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 52; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: 25; y: stage.height-246; width: stage.width-50; height: 140; color: "#eb0b101b"; radius: 8; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 45; y: stage.height-232; text: "Driver profile"; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 22;  }
        Common.LoginForm { id: form; x: 45; y: stage.height-188; width: stage.width-90; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 18; horizontal: true; underline: false; fontFamily: "sans-serif" }
    }
}

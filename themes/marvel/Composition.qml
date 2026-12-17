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
        Rectangle { x: (stage.width-390)/2; y: 90; width: 390; height: 340; color: "#e0000000"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: (stage.width-300)/2; y: 115; width: 300; height: 66; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: (stage.width-300)/2+18; y: 123; text: "MARVEL"; color: "white"; font.family: design.fontFamily; font.pixelSize: 48; font.bold: true; }
        Text { x: (stage.width-300)/2; y: 200; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 32; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: (stage.width-300)/2; y: 250; width: 300; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: false; fontFamily: "sans-serif" }
    }
}

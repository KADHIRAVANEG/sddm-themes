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
        Rectangle { x: stage.width-365; y: 175; width: 335; height: 280; color: "#e51b1a36"; radius: 18; border.color: "transparent"; border.width: 1;  }
        Text { x: 32; y: 60; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 80; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Text { objectName: "greeterTitle"; x: 36; y: 151; text: "Under the same moon"; color: "#e5e0f5"; font.family: "serif"; font.pixelSize: 24;  }
        Text { x: stage.width-340; y: 196; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 20; objectName: "greeterTitle";  }
        Common.LoginForm { id: form; x: stage.width-340; y: 255; width: 285; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 14; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-145; y: 60; width: 65; height: 65; color: "transparent"; radius: 999; border.color: "#eee1ac"; border.width: 3;  }
    }
}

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
        Rectangle { x: 20; y: 65; width: 330; height: 370; color: "#e0000a00"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 42; y: 85; text: "Omnitrix"; color: design.accent; font.family: "monospace"; font.pixelSize: 24;  }
        Text { x: 42; y: 125; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 68; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: 42; y: 210; width: 280; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: 42; y: 230; width: 280; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-180; y: 70; width: 110; height: 110; color: "transparent"; radius: 999; border.color: design.accent; border.width: 2;  }
        Rectangle { x: stage.width-151; y: 123; width: 52; height: 4; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

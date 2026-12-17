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
        Rectangle { x: 0; y: 0; width: 360; height: stage.height; color: "#ce00140a"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 32; y: 70; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 27; objectName: "greeterTitle"; font.italic: true; }
        Text { x: 32; y: 126; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 64; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 32; y: 255; width: 295; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: 32; y: 223; width: 295; height: 3; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 32; y: 213; width: 230; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 32; y: 203; width: 165; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

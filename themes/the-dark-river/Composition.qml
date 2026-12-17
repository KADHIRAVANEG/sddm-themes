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
        Text { x: 30; y: 50; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 58; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Text { x: (stage.width-650)/2; y: stage.height-255; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 32; objectName: "greeterTitle";  }
        Rectangle { x: (stage.width-690)/2; y: stage.height-205; width: 690; height: 78; color: "#e71b170c"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Common.LoginForm { id: form; x: (stage.width-650)/2; y: stage.height-190; width: 650; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: true; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: (stage.width-650)/2; y: stage.height-216; width: 650; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

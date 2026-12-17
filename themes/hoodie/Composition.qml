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
        Rectangle { x: 20; y: 75; width: stage.width-40; height: 375; color: "#df020800"; radius: 0; border.color: design.accent; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 40; y: 94; text: "guest@greeter:~"; color: design.accent; font.family: "monospace"; font.pixelSize: 24;  }
        Rectangle { x: 40; y: 138; width: stage.width-80; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 40; y: 155; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 58; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 40; y: 255; width: 310; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: stage.width-290; y: 230; text: "Access terminal\n\nSelect account\nEnter password\nStart session"; color: design.accent; font.family: "monospace"; font.pixelSize: 20;  }
    }
}

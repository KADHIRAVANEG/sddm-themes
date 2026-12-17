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
        Rectangle { x: stage.width-200; y: 0; width: 2; height: 120; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: stage.width-370; y: 120; width: 340; height: 330; color: "#ed100b20"; radius: 8; border.color: design.accent; border.width: 2;  }
        Text { objectName: "greeterTitle"; x: stage.width-342; y: 145; text: "Into the Spider-Verse"; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 23;  }
        Text { x: stage.width-342; y: 188; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 44; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-342; y: 260; width: 284; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: 40; y: 160; width: 150; height: 150; color: "transparent"; radius: 999; border.color: design.accent; border.width: 2;  }
    }
}

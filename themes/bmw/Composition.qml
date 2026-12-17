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
        Rectangle { x: 0; y: 0; width: 15; height: stage.height; color: "#2c89cf"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 15; y: 0; width: 9; height: stage.height; color: "#173c82"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 24; y: 0; width: 6; height: stage.height; color: "#d1364c"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 48; y: 190; width: 336; height: 280; color: design.surface; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 70; y: 70; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 28; objectName: "greeterTitle";  }
        Text { x: 70; y: 110; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 52; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 70; y: 220; width: 292; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
    }
}

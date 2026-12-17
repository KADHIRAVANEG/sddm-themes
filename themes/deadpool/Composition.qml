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
        Rectangle { x: 0; y: 0; width: 380; height: stage.height; color: "#ed240909"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 28; y: 72; text: "Oh hey, you’re back."; color: "#fff5ec"; font.family: design.fontFamily; font.pixelSize: 30;  }
        Text { x: 28; y: 125; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 56; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 28; y: 245; width: 310; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 22; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 28; y: 445; text: "Maximum effort."; color: design.accent; font.family: design.fontFamily; font.pixelSize: 20;  }
    }
}

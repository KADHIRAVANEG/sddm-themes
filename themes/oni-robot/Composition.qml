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
        Rectangle { x: 30; y: 80; width: 320; height: 350; color: "#ef170d05"; radius: 0; border.color: design.accent; border.width: 2;  }
        Rectangle { x: 22; y: 72; width: 18; height: 18; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 340; y: 420; width: 18; height: 18; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: 52; y: 102; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 24; objectName: "greeterTitle";  }
        Text { x: 52; y: 148; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 58; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 52; y: 235; width: 276; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: stage.width-170; y: 70; text: "鬼"; color: design.accent; font.family: "serif"; font.pixelSize: 100;  }
    }
}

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
        Rectangle { x: 35; y: 95; width: 285; height: 285; color: "transparent"; radius: 999; border.color: "#b7a0d5"; border.width: 2;  }
        Rectangle { x: 50; y: 110; width: 255; height: 255; color: "transparent"; radius: 999; border.color: "#756291"; border.width: 1;  }
        Text { x: 99; y: 192; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 48; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Rectangle { x: stage.width-390; y: 135; width: 360; height: 310; color: "#e3141024"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { x: stage.width-363; y: 157; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 24; objectName: "greeterTitle";  }
        Common.LoginForm { id: form; x: stage.width-363; y: 235; width: 306; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Rectangle { x: 320; y: 237; width: stage.width-710; height: 2; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

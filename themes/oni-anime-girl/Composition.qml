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
        Rectangle { x: stage.width-350; y: 90; width: 320; height: 365; color: "#ed19031c"; radius: 12; border.color: design.accent; border.width: 1;  }
        Text { x: stage.width-326; y: 110; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 27; objectName: "greeterTitle";  }
        Text { x: stage.width-326; y: 165; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 48; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: stage.width-326; y: 250; width: 272; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 25; y: 55; text: "鬼"; color: design.accent; font.family: "serif"; font.pixelSize: 110;  }
    }
}

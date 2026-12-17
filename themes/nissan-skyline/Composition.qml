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
        Rectangle { x: stage.width-405; y: stage.height-380; width: 375; height: 260; color: "#ed122017"; radius: 4; border.color: "transparent"; border.width: 1;  }
        Text { x: stage.width-380; y: stage.height-355; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 23; objectName: "greeterTitle";  }
        Common.LoginForm { id: form; x: stage.width-380; y: stage.height-300; width: 325; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: true; fontFamily: "sans-serif" }
        Text { x: 35; y: 60; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 60; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Text { objectName: "greeterTitle"; x: 35; y: 132; text: "Skyline / Spec R"; color: "#edf2da"; font.family: "monospace"; font.pixelSize: 27;  }
        Rectangle { x: stage.width-405; y: stage.height-380; width: 375; height: 5; color: design.accent; radius: 0; border.color: "transparent"; border.width: 1;  }
    }
}

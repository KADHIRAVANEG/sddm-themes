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
        Rectangle { x: 25; y: 145; width: 330; height: 330; color: "#ee071020"; radius: 0; border.color: design.accent; border.width: 3;  }
        Text { x: 48; y: 166; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 25; objectName: "greeterTitle";  }
        Text { x: 48; y: 211; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 42; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 48; y: 278; width: 284; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: 190; y: 0; width: 1; height: 145; color: "#dddddd"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-210; y: 60; text: "Your friendly\nneighborhood."; color: "white"; font.family: design.fontFamily; font.pixelSize: 24;  }
    }
}

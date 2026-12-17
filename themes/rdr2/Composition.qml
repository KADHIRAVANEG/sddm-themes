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
        Rectangle { x: (stage.width-420)/2; y: 90; width: 420; height: 360; color: design.surface; radius: 0; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: (stage.width-398)/2; y: 101; width: 398; height: 338; color: "transparent"; radius: 0; border.color: design.foreground; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: (stage.width-330)/2; y: 121; text: "WANTED"; color: design.foreground; font.family: "serif"; font.pixelSize: 48; font.bold: true; font.letterSpacing: 8; }
        Text { x: (stage.width-330)/2; y: 185; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 30; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: (stage.width-330)/2; y: 245; width: 330; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 0; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { x: 28; y: 28; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 20; objectName: "greeterTitle";  }
    }
}

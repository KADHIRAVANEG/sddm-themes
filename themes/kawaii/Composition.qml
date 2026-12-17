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
        Rectangle { x: 26; y: 115; width: 338; height: 340; color: design.surface; radius: 28; border.color: "transparent"; border.width: 1;  }
        Rectangle { x: 44; y: 130; width: 44; height: 44; color: "transparent"; radius: 999; border.color: design.accent; border.width: 2;  }
        Text { x: 104; y: 143; text: design.title; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 24; objectName: "greeterTitle";  }
        Text { x: 52; y: 200; text: design.clockText; color: design.foreground; font.family: design.fontFamily; font.pixelSize: 42; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage);  }
        Common.LoginForm { id: form; x: 52; y: 260; width: 286; controller: design.controller; accent: design.accent; foreground: design.foreground; surface: Qt.tint(design.surface, Qt.rgba(design.foreground.r, design.foreground.g, design.foreground.b, 0.06)); cornerRadius: 22; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Text { objectName: "greeterTitle"; x: 314; y: 86; text: "♡"; color: design.accent; font.family: design.fontFamily; font.pixelSize: 48;  }
    }
}

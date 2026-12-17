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
        Rectangle { x: stage.width-360; y: 100; width: 330; height: 350; color: "#f4ffe9f4"; radius: 24; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: stage.width-334; y: 118; text: "Welcome home ♡"; color: "#653c63"; font.family: design.fontFamily; font.pixelSize: 28;  }
        Text { x: stage.width-334; y: 170; text: design.clockText; color: "#653c63"; font.family: design.fontFamily; font.pixelSize: 48; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: stage.width-334; y: 255; width: 278; controller: design.controller; accent: design.accent; foreground: "#653c63"; surface: "#ead4e3"; cornerRadius: 20; horizontal: false; underline: false; fontFamily: "sans-serif" }
        Rectangle { x: stage.width-103; y: 79; width: 48; height: 48; color: "transparent"; radius: 999; border.color: "#653c63"; border.width: 3;  }
    }
}

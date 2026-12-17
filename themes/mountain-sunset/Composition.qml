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
        Rectangle { x: 0; y: 0; width: 335; height: stage.height; color: "#edfff4df"; radius: 0; border.color: "transparent"; border.width: 1;  }
        Text { objectName: "greeterTitle"; x: 30; y: 62; text: "Evening\nstillness"; color: "#453628"; font.family: "serif"; font.pixelSize: 48;  }
        Text { x: 30; y: 203; text: design.clockText; color: "#453628"; font.family: design.fontFamily; font.pixelSize: 42; objectName: "themeClock"; visible: design.width >= 1200 || (!design.controller.busy && !design.controller.errorMessage); }
        Common.LoginForm { id: form; x: 30; y: 290; width: 275; controller: design.controller; accent: design.accent; foreground: "#453628"; surface: "#f3e7d3"; cornerRadius: 4; horizontal: false; underline: true; fontFamily: "sans-serif" }
    }
}
